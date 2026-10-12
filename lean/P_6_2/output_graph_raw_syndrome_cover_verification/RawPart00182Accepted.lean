import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00182Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part182Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part181Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00182_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00182Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5824=true
              exact rawFrame00Block5824_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5825=true
              exact rawFrame00Block5825_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5826=true
              exact rawFrame00Block5826_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5827=true
              exact rawFrame00Block5827_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5828=true
              exact rawFrame00Block5828_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5829=true
              exact rawFrame00Block5829_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5830=true
              exact rawFrame00Block5830_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5831=true
              exact rawFrame00Block5831_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5832=true
              exact rawFrame00Block5832_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5833=true
              exact rawFrame00Block5833_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5834=true
              exact rawFrame00Block5834_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5835=true
              exact rawFrame00Block5835_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5836=true
              exact rawFrame00Block5836_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5837=true
              exact rawFrame00Block5837_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5838=true
              exact rawFrame00Block5838_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5839=true
              exact rawFrame00Block5839_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5840=true
              exact rawFrame00Block5840_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5841=true
              exact rawFrame00Block5841_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5842=true
              exact rawFrame00Block5842_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5843=true
              exact rawFrame00Block5843_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5844=true
              exact rawFrame00Block5844_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5845=true
              exact rawFrame00Block5845_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5846=true
              exact rawFrame00Block5846_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5847=true
              exact rawFrame00Block5847_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5848=true
              exact rawFrame00Block5848_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5849=true
              exact rawFrame00Block5849_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5850=true
              exact rawFrame00Block5850_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5851=true
              exact rawFrame00Block5851_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5852=true
              exact rawFrame00Block5852_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5853=true
              exact rawFrame00Block5853_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5854=true
              exact rawFrame00Block5854_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5855=true
              exact rawFrame00Block5855_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00182Lookup b)=true
    rw [show rawPart00182Lookup b=#[] by simp only [rawPart00182Lookup,if_neg hc]]
    rfl

theorem RawPart00182_size (b : Nat) (hb : b<32) : (rawPart00182Lookup b).size=min 256 (1562275-256*(5824+b)) := by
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
              change rawFrame00Block5824.size=min 256 (1562275-256*(5824+0))
              have he : min 256 (1562275-256*(5824+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5824_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5825.size=min 256 (1562275-256*(5824+1))
              have he : min 256 (1562275-256*(5824+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5825_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5826.size=min 256 (1562275-256*(5824+2))
              have he : min 256 (1562275-256*(5824+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5826_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5827.size=min 256 (1562275-256*(5824+3))
              have he : min 256 (1562275-256*(5824+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5827_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5828.size=min 256 (1562275-256*(5824+4))
              have he : min 256 (1562275-256*(5824+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5828_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5829.size=min 256 (1562275-256*(5824+5))
              have he : min 256 (1562275-256*(5824+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5829_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5830.size=min 256 (1562275-256*(5824+6))
              have he : min 256 (1562275-256*(5824+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5830_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5831.size=min 256 (1562275-256*(5824+7))
              have he : min 256 (1562275-256*(5824+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5831_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5832.size=min 256 (1562275-256*(5824+8))
              have he : min 256 (1562275-256*(5824+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5832_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5833.size=min 256 (1562275-256*(5824+9))
              have he : min 256 (1562275-256*(5824+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5833_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5834.size=min 256 (1562275-256*(5824+10))
              have he : min 256 (1562275-256*(5824+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5834_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5835.size=min 256 (1562275-256*(5824+11))
              have he : min 256 (1562275-256*(5824+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5835_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5836.size=min 256 (1562275-256*(5824+12))
              have he : min 256 (1562275-256*(5824+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5836_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5837.size=min 256 (1562275-256*(5824+13))
              have he : min 256 (1562275-256*(5824+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5837_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5838.size=min 256 (1562275-256*(5824+14))
              have he : min 256 (1562275-256*(5824+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5838_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5839.size=min 256 (1562275-256*(5824+15))
              have he : min 256 (1562275-256*(5824+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5839_size_checked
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
              change rawFrame00Block5840.size=min 256 (1562275-256*(5824+16))
              have he : min 256 (1562275-256*(5824+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5840_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5841.size=min 256 (1562275-256*(5824+17))
              have he : min 256 (1562275-256*(5824+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5841_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5842.size=min 256 (1562275-256*(5824+18))
              have he : min 256 (1562275-256*(5824+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5842_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5843.size=min 256 (1562275-256*(5824+19))
              have he : min 256 (1562275-256*(5824+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5843_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5844.size=min 256 (1562275-256*(5824+20))
              have he : min 256 (1562275-256*(5824+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5844_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5845.size=min 256 (1562275-256*(5824+21))
              have he : min 256 (1562275-256*(5824+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5845_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5846.size=min 256 (1562275-256*(5824+22))
              have he : min 256 (1562275-256*(5824+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5846_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5847.size=min 256 (1562275-256*(5824+23))
              have he : min 256 (1562275-256*(5824+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5847_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5848.size=min 256 (1562275-256*(5824+24))
              have he : min 256 (1562275-256*(5824+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5848_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5849.size=min 256 (1562275-256*(5824+25))
              have he : min 256 (1562275-256*(5824+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5849_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5850.size=min 256 (1562275-256*(5824+26))
              have he : min 256 (1562275-256*(5824+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5850_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5851.size=min 256 (1562275-256*(5824+27))
              have he : min 256 (1562275-256*(5824+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5851_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5852.size=min 256 (1562275-256*(5824+28))
              have he : min 256 (1562275-256*(5824+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5852_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5853.size=min 256 (1562275-256*(5824+29))
              have he : min 256 (1562275-256*(5824+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5853_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5854.size=min 256 (1562275-256*(5824+30))
              have he : min 256 (1562275-256*(5824+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5854_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5855.size=min 256 (1562275-256*(5824+31))
              have he : min 256 (1562275-256*(5824+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5855_size_checked
  ·
    have he : 1562275≤256*(5824+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00182Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00182_boundary (b : Nat) (hb : b<32) (hpos : 0<5824+b) (hactive : 256*(5824+b)<1562275) :
    ((if b=0 then rawPart00182Previous else rawPart00182Lookup (b-1))[255]!).singletonWord <
      ((rawPart00182Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5823[255]!).singletonWord<(rawFrame00Block5824[0]!).singletonWord
            have hs : rawFrame00Block5823.size=256 := beq_iff_eq.mp rawFrame00Block5823_size_checked
            have hh := of_decide_eq_true rawFrame00Block5824_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5824[255]!).singletonWord<(rawFrame00Block5825[0]!).singletonWord
            have hs : rawFrame00Block5824.size=256 := beq_iff_eq.mp rawFrame00Block5824_size_checked
            have hh := of_decide_eq_true rawFrame00Block5825_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5825[255]!).singletonWord<(rawFrame00Block5826[0]!).singletonWord
            have hs : rawFrame00Block5825.size=256 := beq_iff_eq.mp rawFrame00Block5825_size_checked
            have hh := of_decide_eq_true rawFrame00Block5826_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5826[255]!).singletonWord<(rawFrame00Block5827[0]!).singletonWord
            have hs : rawFrame00Block5826.size=256 := beq_iff_eq.mp rawFrame00Block5826_size_checked
            have hh := of_decide_eq_true rawFrame00Block5827_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5827[255]!).singletonWord<(rawFrame00Block5828[0]!).singletonWord
            have hs : rawFrame00Block5827.size=256 := beq_iff_eq.mp rawFrame00Block5827_size_checked
            have hh := of_decide_eq_true rawFrame00Block5828_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5828[255]!).singletonWord<(rawFrame00Block5829[0]!).singletonWord
            have hs : rawFrame00Block5828.size=256 := beq_iff_eq.mp rawFrame00Block5828_size_checked
            have hh := of_decide_eq_true rawFrame00Block5829_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5829[255]!).singletonWord<(rawFrame00Block5830[0]!).singletonWord
            have hs : rawFrame00Block5829.size=256 := beq_iff_eq.mp rawFrame00Block5829_size_checked
            have hh := of_decide_eq_true rawFrame00Block5830_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5830[255]!).singletonWord<(rawFrame00Block5831[0]!).singletonWord
            have hs : rawFrame00Block5830.size=256 := beq_iff_eq.mp rawFrame00Block5830_size_checked
            have hh := of_decide_eq_true rawFrame00Block5831_boundary_checked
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
            change (rawFrame00Block5831[255]!).singletonWord<(rawFrame00Block5832[0]!).singletonWord
            have hs : rawFrame00Block5831.size=256 := beq_iff_eq.mp rawFrame00Block5831_size_checked
            have hh := of_decide_eq_true rawFrame00Block5832_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5832[255]!).singletonWord<(rawFrame00Block5833[0]!).singletonWord
            have hs : rawFrame00Block5832.size=256 := beq_iff_eq.mp rawFrame00Block5832_size_checked
            have hh := of_decide_eq_true rawFrame00Block5833_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5833[255]!).singletonWord<(rawFrame00Block5834[0]!).singletonWord
            have hs : rawFrame00Block5833.size=256 := beq_iff_eq.mp rawFrame00Block5833_size_checked
            have hh := of_decide_eq_true rawFrame00Block5834_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5834[255]!).singletonWord<(rawFrame00Block5835[0]!).singletonWord
            have hs : rawFrame00Block5834.size=256 := beq_iff_eq.mp rawFrame00Block5834_size_checked
            have hh := of_decide_eq_true rawFrame00Block5835_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5835[255]!).singletonWord<(rawFrame00Block5836[0]!).singletonWord
            have hs : rawFrame00Block5835.size=256 := beq_iff_eq.mp rawFrame00Block5835_size_checked
            have hh := of_decide_eq_true rawFrame00Block5836_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5836[255]!).singletonWord<(rawFrame00Block5837[0]!).singletonWord
            have hs : rawFrame00Block5836.size=256 := beq_iff_eq.mp rawFrame00Block5836_size_checked
            have hh := of_decide_eq_true rawFrame00Block5837_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5837[255]!).singletonWord<(rawFrame00Block5838[0]!).singletonWord
            have hs : rawFrame00Block5837.size=256 := beq_iff_eq.mp rawFrame00Block5837_size_checked
            have hh := of_decide_eq_true rawFrame00Block5838_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5838[255]!).singletonWord<(rawFrame00Block5839[0]!).singletonWord
            have hs : rawFrame00Block5838.size=256 := beq_iff_eq.mp rawFrame00Block5838_size_checked
            have hh := of_decide_eq_true rawFrame00Block5839_boundary_checked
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
            change (rawFrame00Block5839[255]!).singletonWord<(rawFrame00Block5840[0]!).singletonWord
            have hs : rawFrame00Block5839.size=256 := beq_iff_eq.mp rawFrame00Block5839_size_checked
            have hh := of_decide_eq_true rawFrame00Block5840_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5840[255]!).singletonWord<(rawFrame00Block5841[0]!).singletonWord
            have hs : rawFrame00Block5840.size=256 := beq_iff_eq.mp rawFrame00Block5840_size_checked
            have hh := of_decide_eq_true rawFrame00Block5841_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5841[255]!).singletonWord<(rawFrame00Block5842[0]!).singletonWord
            have hs : rawFrame00Block5841.size=256 := beq_iff_eq.mp rawFrame00Block5841_size_checked
            have hh := of_decide_eq_true rawFrame00Block5842_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5842[255]!).singletonWord<(rawFrame00Block5843[0]!).singletonWord
            have hs : rawFrame00Block5842.size=256 := beq_iff_eq.mp rawFrame00Block5842_size_checked
            have hh := of_decide_eq_true rawFrame00Block5843_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5843[255]!).singletonWord<(rawFrame00Block5844[0]!).singletonWord
            have hs : rawFrame00Block5843.size=256 := beq_iff_eq.mp rawFrame00Block5843_size_checked
            have hh := of_decide_eq_true rawFrame00Block5844_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5844[255]!).singletonWord<(rawFrame00Block5845[0]!).singletonWord
            have hs : rawFrame00Block5844.size=256 := beq_iff_eq.mp rawFrame00Block5844_size_checked
            have hh := of_decide_eq_true rawFrame00Block5845_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5845[255]!).singletonWord<(rawFrame00Block5846[0]!).singletonWord
            have hs : rawFrame00Block5845.size=256 := beq_iff_eq.mp rawFrame00Block5845_size_checked
            have hh := of_decide_eq_true rawFrame00Block5846_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5846[255]!).singletonWord<(rawFrame00Block5847[0]!).singletonWord
            have hs : rawFrame00Block5846.size=256 := beq_iff_eq.mp rawFrame00Block5846_size_checked
            have hh := of_decide_eq_true rawFrame00Block5847_boundary_checked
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
            change (rawFrame00Block5847[255]!).singletonWord<(rawFrame00Block5848[0]!).singletonWord
            have hs : rawFrame00Block5847.size=256 := beq_iff_eq.mp rawFrame00Block5847_size_checked
            have hh := of_decide_eq_true rawFrame00Block5848_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5848[255]!).singletonWord<(rawFrame00Block5849[0]!).singletonWord
            have hs : rawFrame00Block5848.size=256 := beq_iff_eq.mp rawFrame00Block5848_size_checked
            have hh := of_decide_eq_true rawFrame00Block5849_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5849[255]!).singletonWord<(rawFrame00Block5850[0]!).singletonWord
            have hs : rawFrame00Block5849.size=256 := beq_iff_eq.mp rawFrame00Block5849_size_checked
            have hh := of_decide_eq_true rawFrame00Block5850_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5850[255]!).singletonWord<(rawFrame00Block5851[0]!).singletonWord
            have hs : rawFrame00Block5850.size=256 := beq_iff_eq.mp rawFrame00Block5850_size_checked
            have hh := of_decide_eq_true rawFrame00Block5851_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5851[255]!).singletonWord<(rawFrame00Block5852[0]!).singletonWord
            have hs : rawFrame00Block5851.size=256 := beq_iff_eq.mp rawFrame00Block5851_size_checked
            have hh := of_decide_eq_true rawFrame00Block5852_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5852[255]!).singletonWord<(rawFrame00Block5853[0]!).singletonWord
            have hs : rawFrame00Block5852.size=256 := beq_iff_eq.mp rawFrame00Block5852_size_checked
            have hh := of_decide_eq_true rawFrame00Block5853_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5853[255]!).singletonWord<(rawFrame00Block5854[0]!).singletonWord
            have hs : rawFrame00Block5853.size=256 := beq_iff_eq.mp rawFrame00Block5853_size_checked
            have hh := of_decide_eq_true rawFrame00Block5854_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5854[255]!).singletonWord<(rawFrame00Block5855[0]!).singletonWord
            have hs : rawFrame00Block5854.size=256 := beq_iff_eq.mp rawFrame00Block5854_size_checked
            have hh := of_decide_eq_true rawFrame00Block5855_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00182_checked
#print axioms RawPart00182_size
#print axioms RawPart00182_boundary

end TanukiP62.RawSyndromeCover.CertificateData
