import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00179Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part179Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part178Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00179_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00179Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5728=true
              exact rawFrame00Block5728_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5729=true
              exact rawFrame00Block5729_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5730=true
              exact rawFrame00Block5730_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5731=true
              exact rawFrame00Block5731_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5732=true
              exact rawFrame00Block5732_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5733=true
              exact rawFrame00Block5733_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5734=true
              exact rawFrame00Block5734_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5735=true
              exact rawFrame00Block5735_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5736=true
              exact rawFrame00Block5736_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5737=true
              exact rawFrame00Block5737_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5738=true
              exact rawFrame00Block5738_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5739=true
              exact rawFrame00Block5739_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5740=true
              exact rawFrame00Block5740_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5741=true
              exact rawFrame00Block5741_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5742=true
              exact rawFrame00Block5742_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5743=true
              exact rawFrame00Block5743_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5744=true
              exact rawFrame00Block5744_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5745=true
              exact rawFrame00Block5745_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5746=true
              exact rawFrame00Block5746_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5747=true
              exact rawFrame00Block5747_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5748=true
              exact rawFrame00Block5748_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5749=true
              exact rawFrame00Block5749_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5750=true
              exact rawFrame00Block5750_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5751=true
              exact rawFrame00Block5751_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5752=true
              exact rawFrame00Block5752_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5753=true
              exact rawFrame00Block5753_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5754=true
              exact rawFrame00Block5754_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5755=true
              exact rawFrame00Block5755_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5756=true
              exact rawFrame00Block5756_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5757=true
              exact rawFrame00Block5757_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5758=true
              exact rawFrame00Block5758_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5759=true
              exact rawFrame00Block5759_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00179Lookup b)=true
    rw [show rawPart00179Lookup b=#[] by simp only [rawPart00179Lookup,if_neg hc]]
    rfl

theorem RawPart00179_size (b : Nat) (hb : b<32) : (rawPart00179Lookup b).size=min 256 (1562275-256*(5728+b)) := by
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
              change rawFrame00Block5728.size=min 256 (1562275-256*(5728+0))
              have he : min 256 (1562275-256*(5728+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5728_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5729.size=min 256 (1562275-256*(5728+1))
              have he : min 256 (1562275-256*(5728+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5729_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5730.size=min 256 (1562275-256*(5728+2))
              have he : min 256 (1562275-256*(5728+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5730_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5731.size=min 256 (1562275-256*(5728+3))
              have he : min 256 (1562275-256*(5728+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5731_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5732.size=min 256 (1562275-256*(5728+4))
              have he : min 256 (1562275-256*(5728+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5732_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5733.size=min 256 (1562275-256*(5728+5))
              have he : min 256 (1562275-256*(5728+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5733_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5734.size=min 256 (1562275-256*(5728+6))
              have he : min 256 (1562275-256*(5728+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5734_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5735.size=min 256 (1562275-256*(5728+7))
              have he : min 256 (1562275-256*(5728+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5735_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5736.size=min 256 (1562275-256*(5728+8))
              have he : min 256 (1562275-256*(5728+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5736_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5737.size=min 256 (1562275-256*(5728+9))
              have he : min 256 (1562275-256*(5728+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5737_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5738.size=min 256 (1562275-256*(5728+10))
              have he : min 256 (1562275-256*(5728+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5738_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5739.size=min 256 (1562275-256*(5728+11))
              have he : min 256 (1562275-256*(5728+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5739_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5740.size=min 256 (1562275-256*(5728+12))
              have he : min 256 (1562275-256*(5728+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5740_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5741.size=min 256 (1562275-256*(5728+13))
              have he : min 256 (1562275-256*(5728+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5741_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5742.size=min 256 (1562275-256*(5728+14))
              have he : min 256 (1562275-256*(5728+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5742_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5743.size=min 256 (1562275-256*(5728+15))
              have he : min 256 (1562275-256*(5728+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5743_size_checked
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
              change rawFrame00Block5744.size=min 256 (1562275-256*(5728+16))
              have he : min 256 (1562275-256*(5728+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5744_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5745.size=min 256 (1562275-256*(5728+17))
              have he : min 256 (1562275-256*(5728+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5745_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5746.size=min 256 (1562275-256*(5728+18))
              have he : min 256 (1562275-256*(5728+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5746_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5747.size=min 256 (1562275-256*(5728+19))
              have he : min 256 (1562275-256*(5728+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5747_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5748.size=min 256 (1562275-256*(5728+20))
              have he : min 256 (1562275-256*(5728+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5748_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5749.size=min 256 (1562275-256*(5728+21))
              have he : min 256 (1562275-256*(5728+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5749_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5750.size=min 256 (1562275-256*(5728+22))
              have he : min 256 (1562275-256*(5728+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5750_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5751.size=min 256 (1562275-256*(5728+23))
              have he : min 256 (1562275-256*(5728+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5751_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5752.size=min 256 (1562275-256*(5728+24))
              have he : min 256 (1562275-256*(5728+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5752_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5753.size=min 256 (1562275-256*(5728+25))
              have he : min 256 (1562275-256*(5728+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5753_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5754.size=min 256 (1562275-256*(5728+26))
              have he : min 256 (1562275-256*(5728+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5754_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5755.size=min 256 (1562275-256*(5728+27))
              have he : min 256 (1562275-256*(5728+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5755_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5756.size=min 256 (1562275-256*(5728+28))
              have he : min 256 (1562275-256*(5728+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5756_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5757.size=min 256 (1562275-256*(5728+29))
              have he : min 256 (1562275-256*(5728+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5757_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5758.size=min 256 (1562275-256*(5728+30))
              have he : min 256 (1562275-256*(5728+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5758_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5759.size=min 256 (1562275-256*(5728+31))
              have he : min 256 (1562275-256*(5728+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5759_size_checked
  ·
    have he : 1562275≤256*(5728+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00179Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00179_boundary (b : Nat) (hb : b<32) (hpos : 0<5728+b) (hactive : 256*(5728+b)<1562275) :
    ((if b=0 then rawPart00179Previous else rawPart00179Lookup (b-1))[255]!).singletonWord <
      ((rawPart00179Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5727[255]!).singletonWord<(rawFrame00Block5728[0]!).singletonWord
            have hs : rawFrame00Block5727.size=256 := beq_iff_eq.mp rawFrame00Block5727_size_checked
            have hh := of_decide_eq_true rawFrame00Block5728_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5728[255]!).singletonWord<(rawFrame00Block5729[0]!).singletonWord
            have hs : rawFrame00Block5728.size=256 := beq_iff_eq.mp rawFrame00Block5728_size_checked
            have hh := of_decide_eq_true rawFrame00Block5729_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5729[255]!).singletonWord<(rawFrame00Block5730[0]!).singletonWord
            have hs : rawFrame00Block5729.size=256 := beq_iff_eq.mp rawFrame00Block5729_size_checked
            have hh := of_decide_eq_true rawFrame00Block5730_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5730[255]!).singletonWord<(rawFrame00Block5731[0]!).singletonWord
            have hs : rawFrame00Block5730.size=256 := beq_iff_eq.mp rawFrame00Block5730_size_checked
            have hh := of_decide_eq_true rawFrame00Block5731_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5731[255]!).singletonWord<(rawFrame00Block5732[0]!).singletonWord
            have hs : rawFrame00Block5731.size=256 := beq_iff_eq.mp rawFrame00Block5731_size_checked
            have hh := of_decide_eq_true rawFrame00Block5732_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5732[255]!).singletonWord<(rawFrame00Block5733[0]!).singletonWord
            have hs : rawFrame00Block5732.size=256 := beq_iff_eq.mp rawFrame00Block5732_size_checked
            have hh := of_decide_eq_true rawFrame00Block5733_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5733[255]!).singletonWord<(rawFrame00Block5734[0]!).singletonWord
            have hs : rawFrame00Block5733.size=256 := beq_iff_eq.mp rawFrame00Block5733_size_checked
            have hh := of_decide_eq_true rawFrame00Block5734_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5734[255]!).singletonWord<(rawFrame00Block5735[0]!).singletonWord
            have hs : rawFrame00Block5734.size=256 := beq_iff_eq.mp rawFrame00Block5734_size_checked
            have hh := of_decide_eq_true rawFrame00Block5735_boundary_checked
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
            change (rawFrame00Block5735[255]!).singletonWord<(rawFrame00Block5736[0]!).singletonWord
            have hs : rawFrame00Block5735.size=256 := beq_iff_eq.mp rawFrame00Block5735_size_checked
            have hh := of_decide_eq_true rawFrame00Block5736_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5736[255]!).singletonWord<(rawFrame00Block5737[0]!).singletonWord
            have hs : rawFrame00Block5736.size=256 := beq_iff_eq.mp rawFrame00Block5736_size_checked
            have hh := of_decide_eq_true rawFrame00Block5737_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5737[255]!).singletonWord<(rawFrame00Block5738[0]!).singletonWord
            have hs : rawFrame00Block5737.size=256 := beq_iff_eq.mp rawFrame00Block5737_size_checked
            have hh := of_decide_eq_true rawFrame00Block5738_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5738[255]!).singletonWord<(rawFrame00Block5739[0]!).singletonWord
            have hs : rawFrame00Block5738.size=256 := beq_iff_eq.mp rawFrame00Block5738_size_checked
            have hh := of_decide_eq_true rawFrame00Block5739_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5739[255]!).singletonWord<(rawFrame00Block5740[0]!).singletonWord
            have hs : rawFrame00Block5739.size=256 := beq_iff_eq.mp rawFrame00Block5739_size_checked
            have hh := of_decide_eq_true rawFrame00Block5740_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5740[255]!).singletonWord<(rawFrame00Block5741[0]!).singletonWord
            have hs : rawFrame00Block5740.size=256 := beq_iff_eq.mp rawFrame00Block5740_size_checked
            have hh := of_decide_eq_true rawFrame00Block5741_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5741[255]!).singletonWord<(rawFrame00Block5742[0]!).singletonWord
            have hs : rawFrame00Block5741.size=256 := beq_iff_eq.mp rawFrame00Block5741_size_checked
            have hh := of_decide_eq_true rawFrame00Block5742_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5742[255]!).singletonWord<(rawFrame00Block5743[0]!).singletonWord
            have hs : rawFrame00Block5742.size=256 := beq_iff_eq.mp rawFrame00Block5742_size_checked
            have hh := of_decide_eq_true rawFrame00Block5743_boundary_checked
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
            change (rawFrame00Block5743[255]!).singletonWord<(rawFrame00Block5744[0]!).singletonWord
            have hs : rawFrame00Block5743.size=256 := beq_iff_eq.mp rawFrame00Block5743_size_checked
            have hh := of_decide_eq_true rawFrame00Block5744_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5744[255]!).singletonWord<(rawFrame00Block5745[0]!).singletonWord
            have hs : rawFrame00Block5744.size=256 := beq_iff_eq.mp rawFrame00Block5744_size_checked
            have hh := of_decide_eq_true rawFrame00Block5745_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5745[255]!).singletonWord<(rawFrame00Block5746[0]!).singletonWord
            have hs : rawFrame00Block5745.size=256 := beq_iff_eq.mp rawFrame00Block5745_size_checked
            have hh := of_decide_eq_true rawFrame00Block5746_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5746[255]!).singletonWord<(rawFrame00Block5747[0]!).singletonWord
            have hs : rawFrame00Block5746.size=256 := beq_iff_eq.mp rawFrame00Block5746_size_checked
            have hh := of_decide_eq_true rawFrame00Block5747_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5747[255]!).singletonWord<(rawFrame00Block5748[0]!).singletonWord
            have hs : rawFrame00Block5747.size=256 := beq_iff_eq.mp rawFrame00Block5747_size_checked
            have hh := of_decide_eq_true rawFrame00Block5748_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5748[255]!).singletonWord<(rawFrame00Block5749[0]!).singletonWord
            have hs : rawFrame00Block5748.size=256 := beq_iff_eq.mp rawFrame00Block5748_size_checked
            have hh := of_decide_eq_true rawFrame00Block5749_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5749[255]!).singletonWord<(rawFrame00Block5750[0]!).singletonWord
            have hs : rawFrame00Block5749.size=256 := beq_iff_eq.mp rawFrame00Block5749_size_checked
            have hh := of_decide_eq_true rawFrame00Block5750_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5750[255]!).singletonWord<(rawFrame00Block5751[0]!).singletonWord
            have hs : rawFrame00Block5750.size=256 := beq_iff_eq.mp rawFrame00Block5750_size_checked
            have hh := of_decide_eq_true rawFrame00Block5751_boundary_checked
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
            change (rawFrame00Block5751[255]!).singletonWord<(rawFrame00Block5752[0]!).singletonWord
            have hs : rawFrame00Block5751.size=256 := beq_iff_eq.mp rawFrame00Block5751_size_checked
            have hh := of_decide_eq_true rawFrame00Block5752_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5752[255]!).singletonWord<(rawFrame00Block5753[0]!).singletonWord
            have hs : rawFrame00Block5752.size=256 := beq_iff_eq.mp rawFrame00Block5752_size_checked
            have hh := of_decide_eq_true rawFrame00Block5753_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5753[255]!).singletonWord<(rawFrame00Block5754[0]!).singletonWord
            have hs : rawFrame00Block5753.size=256 := beq_iff_eq.mp rawFrame00Block5753_size_checked
            have hh := of_decide_eq_true rawFrame00Block5754_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5754[255]!).singletonWord<(rawFrame00Block5755[0]!).singletonWord
            have hs : rawFrame00Block5754.size=256 := beq_iff_eq.mp rawFrame00Block5754_size_checked
            have hh := of_decide_eq_true rawFrame00Block5755_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5755[255]!).singletonWord<(rawFrame00Block5756[0]!).singletonWord
            have hs : rawFrame00Block5755.size=256 := beq_iff_eq.mp rawFrame00Block5755_size_checked
            have hh := of_decide_eq_true rawFrame00Block5756_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5756[255]!).singletonWord<(rawFrame00Block5757[0]!).singletonWord
            have hs : rawFrame00Block5756.size=256 := beq_iff_eq.mp rawFrame00Block5756_size_checked
            have hh := of_decide_eq_true rawFrame00Block5757_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5757[255]!).singletonWord<(rawFrame00Block5758[0]!).singletonWord
            have hs : rawFrame00Block5757.size=256 := beq_iff_eq.mp rawFrame00Block5757_size_checked
            have hh := of_decide_eq_true rawFrame00Block5758_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5758[255]!).singletonWord<(rawFrame00Block5759[0]!).singletonWord
            have hs : rawFrame00Block5758.size=256 := beq_iff_eq.mp rawFrame00Block5758_size_checked
            have hh := of_decide_eq_true rawFrame00Block5759_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00179_checked
#print axioms RawPart00179_size
#print axioms RawPart00179_boundary

end TanukiP62.RawSyndromeCover.CertificateData
