import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00173Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part173Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part172Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00173_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00173Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5536=true
              exact rawFrame00Block5536_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5537=true
              exact rawFrame00Block5537_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5538=true
              exact rawFrame00Block5538_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5539=true
              exact rawFrame00Block5539_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5540=true
              exact rawFrame00Block5540_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5541=true
              exact rawFrame00Block5541_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5542=true
              exact rawFrame00Block5542_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5543=true
              exact rawFrame00Block5543_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5544=true
              exact rawFrame00Block5544_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5545=true
              exact rawFrame00Block5545_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5546=true
              exact rawFrame00Block5546_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5547=true
              exact rawFrame00Block5547_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5548=true
              exact rawFrame00Block5548_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5549=true
              exact rawFrame00Block5549_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5550=true
              exact rawFrame00Block5550_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5551=true
              exact rawFrame00Block5551_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5552=true
              exact rawFrame00Block5552_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5553=true
              exact rawFrame00Block5553_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5554=true
              exact rawFrame00Block5554_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5555=true
              exact rawFrame00Block5555_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5556=true
              exact rawFrame00Block5556_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5557=true
              exact rawFrame00Block5557_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5558=true
              exact rawFrame00Block5558_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5559=true
              exact rawFrame00Block5559_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5560=true
              exact rawFrame00Block5560_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5561=true
              exact rawFrame00Block5561_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5562=true
              exact rawFrame00Block5562_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5563=true
              exact rawFrame00Block5563_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5564=true
              exact rawFrame00Block5564_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5565=true
              exact rawFrame00Block5565_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5566=true
              exact rawFrame00Block5566_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5567=true
              exact rawFrame00Block5567_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00173Lookup b)=true
    rw [show rawPart00173Lookup b=#[] by simp only [rawPart00173Lookup,if_neg hc]]
    rfl

theorem RawPart00173_size (b : Nat) (hb : b<32) : (rawPart00173Lookup b).size=min 256 (1562275-256*(5536+b)) := by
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
              change rawFrame00Block5536.size=min 256 (1562275-256*(5536+0))
              have he : min 256 (1562275-256*(5536+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5536_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5537.size=min 256 (1562275-256*(5536+1))
              have he : min 256 (1562275-256*(5536+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5537_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5538.size=min 256 (1562275-256*(5536+2))
              have he : min 256 (1562275-256*(5536+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5538_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5539.size=min 256 (1562275-256*(5536+3))
              have he : min 256 (1562275-256*(5536+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5539_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5540.size=min 256 (1562275-256*(5536+4))
              have he : min 256 (1562275-256*(5536+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5540_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5541.size=min 256 (1562275-256*(5536+5))
              have he : min 256 (1562275-256*(5536+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5541_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5542.size=min 256 (1562275-256*(5536+6))
              have he : min 256 (1562275-256*(5536+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5542_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5543.size=min 256 (1562275-256*(5536+7))
              have he : min 256 (1562275-256*(5536+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5543_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5544.size=min 256 (1562275-256*(5536+8))
              have he : min 256 (1562275-256*(5536+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5544_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5545.size=min 256 (1562275-256*(5536+9))
              have he : min 256 (1562275-256*(5536+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5545_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5546.size=min 256 (1562275-256*(5536+10))
              have he : min 256 (1562275-256*(5536+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5546_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5547.size=min 256 (1562275-256*(5536+11))
              have he : min 256 (1562275-256*(5536+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5547_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5548.size=min 256 (1562275-256*(5536+12))
              have he : min 256 (1562275-256*(5536+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5548_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5549.size=min 256 (1562275-256*(5536+13))
              have he : min 256 (1562275-256*(5536+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5549_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5550.size=min 256 (1562275-256*(5536+14))
              have he : min 256 (1562275-256*(5536+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5550_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5551.size=min 256 (1562275-256*(5536+15))
              have he : min 256 (1562275-256*(5536+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5551_size_checked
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
              change rawFrame00Block5552.size=min 256 (1562275-256*(5536+16))
              have he : min 256 (1562275-256*(5536+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5552_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5553.size=min 256 (1562275-256*(5536+17))
              have he : min 256 (1562275-256*(5536+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5553_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5554.size=min 256 (1562275-256*(5536+18))
              have he : min 256 (1562275-256*(5536+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5554_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5555.size=min 256 (1562275-256*(5536+19))
              have he : min 256 (1562275-256*(5536+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5555_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5556.size=min 256 (1562275-256*(5536+20))
              have he : min 256 (1562275-256*(5536+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5556_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5557.size=min 256 (1562275-256*(5536+21))
              have he : min 256 (1562275-256*(5536+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5557_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5558.size=min 256 (1562275-256*(5536+22))
              have he : min 256 (1562275-256*(5536+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5558_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5559.size=min 256 (1562275-256*(5536+23))
              have he : min 256 (1562275-256*(5536+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5559_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5560.size=min 256 (1562275-256*(5536+24))
              have he : min 256 (1562275-256*(5536+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5560_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5561.size=min 256 (1562275-256*(5536+25))
              have he : min 256 (1562275-256*(5536+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5561_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5562.size=min 256 (1562275-256*(5536+26))
              have he : min 256 (1562275-256*(5536+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5562_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5563.size=min 256 (1562275-256*(5536+27))
              have he : min 256 (1562275-256*(5536+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5563_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5564.size=min 256 (1562275-256*(5536+28))
              have he : min 256 (1562275-256*(5536+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5564_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5565.size=min 256 (1562275-256*(5536+29))
              have he : min 256 (1562275-256*(5536+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5565_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5566.size=min 256 (1562275-256*(5536+30))
              have he : min 256 (1562275-256*(5536+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5566_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5567.size=min 256 (1562275-256*(5536+31))
              have he : min 256 (1562275-256*(5536+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5567_size_checked
  ·
    have he : 1562275≤256*(5536+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00173Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00173_boundary (b : Nat) (hb : b<32) (hpos : 0<5536+b) (hactive : 256*(5536+b)<1562275) :
    ((if b=0 then rawPart00173Previous else rawPart00173Lookup (b-1))[255]!).singletonWord <
      ((rawPart00173Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5535[255]!).singletonWord<(rawFrame00Block5536[0]!).singletonWord
            have hs : rawFrame00Block5535.size=256 := beq_iff_eq.mp rawFrame00Block5535_size_checked
            have hh := of_decide_eq_true rawFrame00Block5536_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5536[255]!).singletonWord<(rawFrame00Block5537[0]!).singletonWord
            have hs : rawFrame00Block5536.size=256 := beq_iff_eq.mp rawFrame00Block5536_size_checked
            have hh := of_decide_eq_true rawFrame00Block5537_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5537[255]!).singletonWord<(rawFrame00Block5538[0]!).singletonWord
            have hs : rawFrame00Block5537.size=256 := beq_iff_eq.mp rawFrame00Block5537_size_checked
            have hh := of_decide_eq_true rawFrame00Block5538_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5538[255]!).singletonWord<(rawFrame00Block5539[0]!).singletonWord
            have hs : rawFrame00Block5538.size=256 := beq_iff_eq.mp rawFrame00Block5538_size_checked
            have hh := of_decide_eq_true rawFrame00Block5539_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5539[255]!).singletonWord<(rawFrame00Block5540[0]!).singletonWord
            have hs : rawFrame00Block5539.size=256 := beq_iff_eq.mp rawFrame00Block5539_size_checked
            have hh := of_decide_eq_true rawFrame00Block5540_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5540[255]!).singletonWord<(rawFrame00Block5541[0]!).singletonWord
            have hs : rawFrame00Block5540.size=256 := beq_iff_eq.mp rawFrame00Block5540_size_checked
            have hh := of_decide_eq_true rawFrame00Block5541_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5541[255]!).singletonWord<(rawFrame00Block5542[0]!).singletonWord
            have hs : rawFrame00Block5541.size=256 := beq_iff_eq.mp rawFrame00Block5541_size_checked
            have hh := of_decide_eq_true rawFrame00Block5542_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5542[255]!).singletonWord<(rawFrame00Block5543[0]!).singletonWord
            have hs : rawFrame00Block5542.size=256 := beq_iff_eq.mp rawFrame00Block5542_size_checked
            have hh := of_decide_eq_true rawFrame00Block5543_boundary_checked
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
            change (rawFrame00Block5543[255]!).singletonWord<(rawFrame00Block5544[0]!).singletonWord
            have hs : rawFrame00Block5543.size=256 := beq_iff_eq.mp rawFrame00Block5543_size_checked
            have hh := of_decide_eq_true rawFrame00Block5544_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5544[255]!).singletonWord<(rawFrame00Block5545[0]!).singletonWord
            have hs : rawFrame00Block5544.size=256 := beq_iff_eq.mp rawFrame00Block5544_size_checked
            have hh := of_decide_eq_true rawFrame00Block5545_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5545[255]!).singletonWord<(rawFrame00Block5546[0]!).singletonWord
            have hs : rawFrame00Block5545.size=256 := beq_iff_eq.mp rawFrame00Block5545_size_checked
            have hh := of_decide_eq_true rawFrame00Block5546_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5546[255]!).singletonWord<(rawFrame00Block5547[0]!).singletonWord
            have hs : rawFrame00Block5546.size=256 := beq_iff_eq.mp rawFrame00Block5546_size_checked
            have hh := of_decide_eq_true rawFrame00Block5547_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5547[255]!).singletonWord<(rawFrame00Block5548[0]!).singletonWord
            have hs : rawFrame00Block5547.size=256 := beq_iff_eq.mp rawFrame00Block5547_size_checked
            have hh := of_decide_eq_true rawFrame00Block5548_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5548[255]!).singletonWord<(rawFrame00Block5549[0]!).singletonWord
            have hs : rawFrame00Block5548.size=256 := beq_iff_eq.mp rawFrame00Block5548_size_checked
            have hh := of_decide_eq_true rawFrame00Block5549_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5549[255]!).singletonWord<(rawFrame00Block5550[0]!).singletonWord
            have hs : rawFrame00Block5549.size=256 := beq_iff_eq.mp rawFrame00Block5549_size_checked
            have hh := of_decide_eq_true rawFrame00Block5550_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5550[255]!).singletonWord<(rawFrame00Block5551[0]!).singletonWord
            have hs : rawFrame00Block5550.size=256 := beq_iff_eq.mp rawFrame00Block5550_size_checked
            have hh := of_decide_eq_true rawFrame00Block5551_boundary_checked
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
            change (rawFrame00Block5551[255]!).singletonWord<(rawFrame00Block5552[0]!).singletonWord
            have hs : rawFrame00Block5551.size=256 := beq_iff_eq.mp rawFrame00Block5551_size_checked
            have hh := of_decide_eq_true rawFrame00Block5552_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5552[255]!).singletonWord<(rawFrame00Block5553[0]!).singletonWord
            have hs : rawFrame00Block5552.size=256 := beq_iff_eq.mp rawFrame00Block5552_size_checked
            have hh := of_decide_eq_true rawFrame00Block5553_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5553[255]!).singletonWord<(rawFrame00Block5554[0]!).singletonWord
            have hs : rawFrame00Block5553.size=256 := beq_iff_eq.mp rawFrame00Block5553_size_checked
            have hh := of_decide_eq_true rawFrame00Block5554_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5554[255]!).singletonWord<(rawFrame00Block5555[0]!).singletonWord
            have hs : rawFrame00Block5554.size=256 := beq_iff_eq.mp rawFrame00Block5554_size_checked
            have hh := of_decide_eq_true rawFrame00Block5555_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5555[255]!).singletonWord<(rawFrame00Block5556[0]!).singletonWord
            have hs : rawFrame00Block5555.size=256 := beq_iff_eq.mp rawFrame00Block5555_size_checked
            have hh := of_decide_eq_true rawFrame00Block5556_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5556[255]!).singletonWord<(rawFrame00Block5557[0]!).singletonWord
            have hs : rawFrame00Block5556.size=256 := beq_iff_eq.mp rawFrame00Block5556_size_checked
            have hh := of_decide_eq_true rawFrame00Block5557_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5557[255]!).singletonWord<(rawFrame00Block5558[0]!).singletonWord
            have hs : rawFrame00Block5557.size=256 := beq_iff_eq.mp rawFrame00Block5557_size_checked
            have hh := of_decide_eq_true rawFrame00Block5558_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5558[255]!).singletonWord<(rawFrame00Block5559[0]!).singletonWord
            have hs : rawFrame00Block5558.size=256 := beq_iff_eq.mp rawFrame00Block5558_size_checked
            have hh := of_decide_eq_true rawFrame00Block5559_boundary_checked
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
            change (rawFrame00Block5559[255]!).singletonWord<(rawFrame00Block5560[0]!).singletonWord
            have hs : rawFrame00Block5559.size=256 := beq_iff_eq.mp rawFrame00Block5559_size_checked
            have hh := of_decide_eq_true rawFrame00Block5560_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5560[255]!).singletonWord<(rawFrame00Block5561[0]!).singletonWord
            have hs : rawFrame00Block5560.size=256 := beq_iff_eq.mp rawFrame00Block5560_size_checked
            have hh := of_decide_eq_true rawFrame00Block5561_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5561[255]!).singletonWord<(rawFrame00Block5562[0]!).singletonWord
            have hs : rawFrame00Block5561.size=256 := beq_iff_eq.mp rawFrame00Block5561_size_checked
            have hh := of_decide_eq_true rawFrame00Block5562_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5562[255]!).singletonWord<(rawFrame00Block5563[0]!).singletonWord
            have hs : rawFrame00Block5562.size=256 := beq_iff_eq.mp rawFrame00Block5562_size_checked
            have hh := of_decide_eq_true rawFrame00Block5563_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5563[255]!).singletonWord<(rawFrame00Block5564[0]!).singletonWord
            have hs : rawFrame00Block5563.size=256 := beq_iff_eq.mp rawFrame00Block5563_size_checked
            have hh := of_decide_eq_true rawFrame00Block5564_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5564[255]!).singletonWord<(rawFrame00Block5565[0]!).singletonWord
            have hs : rawFrame00Block5564.size=256 := beq_iff_eq.mp rawFrame00Block5564_size_checked
            have hh := of_decide_eq_true rawFrame00Block5565_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5565[255]!).singletonWord<(rawFrame00Block5566[0]!).singletonWord
            have hs : rawFrame00Block5565.size=256 := beq_iff_eq.mp rawFrame00Block5565_size_checked
            have hh := of_decide_eq_true rawFrame00Block5566_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5566[255]!).singletonWord<(rawFrame00Block5567[0]!).singletonWord
            have hs : rawFrame00Block5566.size=256 := beq_iff_eq.mp rawFrame00Block5566_size_checked
            have hh := of_decide_eq_true rawFrame00Block5567_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00173_checked
#print axioms RawPart00173_size
#print axioms RawPart00173_boundary

end TanukiP62.RawSyndromeCover.CertificateData
