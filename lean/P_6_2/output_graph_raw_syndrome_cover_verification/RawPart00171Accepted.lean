import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00171Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part171Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part170Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00171_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00171Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5472=true
              exact rawFrame00Block5472_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5473=true
              exact rawFrame00Block5473_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5474=true
              exact rawFrame00Block5474_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5475=true
              exact rawFrame00Block5475_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5476=true
              exact rawFrame00Block5476_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5477=true
              exact rawFrame00Block5477_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5478=true
              exact rawFrame00Block5478_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5479=true
              exact rawFrame00Block5479_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5480=true
              exact rawFrame00Block5480_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5481=true
              exact rawFrame00Block5481_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5482=true
              exact rawFrame00Block5482_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5483=true
              exact rawFrame00Block5483_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5484=true
              exact rawFrame00Block5484_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5485=true
              exact rawFrame00Block5485_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5486=true
              exact rawFrame00Block5486_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5487=true
              exact rawFrame00Block5487_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5488=true
              exact rawFrame00Block5488_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5489=true
              exact rawFrame00Block5489_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5490=true
              exact rawFrame00Block5490_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5491=true
              exact rawFrame00Block5491_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5492=true
              exact rawFrame00Block5492_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5493=true
              exact rawFrame00Block5493_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5494=true
              exact rawFrame00Block5494_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5495=true
              exact rawFrame00Block5495_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5496=true
              exact rawFrame00Block5496_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5497=true
              exact rawFrame00Block5497_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5498=true
              exact rawFrame00Block5498_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5499=true
              exact rawFrame00Block5499_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5500=true
              exact rawFrame00Block5500_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5501=true
              exact rawFrame00Block5501_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5502=true
              exact rawFrame00Block5502_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5503=true
              exact rawFrame00Block5503_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00171Lookup b)=true
    rw [show rawPart00171Lookup b=#[] by simp only [rawPart00171Lookup,if_neg hc]]
    rfl

theorem RawPart00171_size (b : Nat) (hb : b<32) : (rawPart00171Lookup b).size=min 256 (1562275-256*(5472+b)) := by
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
              change rawFrame00Block5472.size=min 256 (1562275-256*(5472+0))
              have he : min 256 (1562275-256*(5472+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5472_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5473.size=min 256 (1562275-256*(5472+1))
              have he : min 256 (1562275-256*(5472+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5473_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5474.size=min 256 (1562275-256*(5472+2))
              have he : min 256 (1562275-256*(5472+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5474_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5475.size=min 256 (1562275-256*(5472+3))
              have he : min 256 (1562275-256*(5472+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5475_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5476.size=min 256 (1562275-256*(5472+4))
              have he : min 256 (1562275-256*(5472+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5476_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5477.size=min 256 (1562275-256*(5472+5))
              have he : min 256 (1562275-256*(5472+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5477_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5478.size=min 256 (1562275-256*(5472+6))
              have he : min 256 (1562275-256*(5472+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5478_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5479.size=min 256 (1562275-256*(5472+7))
              have he : min 256 (1562275-256*(5472+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5479_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5480.size=min 256 (1562275-256*(5472+8))
              have he : min 256 (1562275-256*(5472+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5480_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5481.size=min 256 (1562275-256*(5472+9))
              have he : min 256 (1562275-256*(5472+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5481_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5482.size=min 256 (1562275-256*(5472+10))
              have he : min 256 (1562275-256*(5472+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5482_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5483.size=min 256 (1562275-256*(5472+11))
              have he : min 256 (1562275-256*(5472+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5483_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5484.size=min 256 (1562275-256*(5472+12))
              have he : min 256 (1562275-256*(5472+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5484_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5485.size=min 256 (1562275-256*(5472+13))
              have he : min 256 (1562275-256*(5472+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5485_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5486.size=min 256 (1562275-256*(5472+14))
              have he : min 256 (1562275-256*(5472+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5486_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5487.size=min 256 (1562275-256*(5472+15))
              have he : min 256 (1562275-256*(5472+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5487_size_checked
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
              change rawFrame00Block5488.size=min 256 (1562275-256*(5472+16))
              have he : min 256 (1562275-256*(5472+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5488_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5489.size=min 256 (1562275-256*(5472+17))
              have he : min 256 (1562275-256*(5472+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5489_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5490.size=min 256 (1562275-256*(5472+18))
              have he : min 256 (1562275-256*(5472+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5490_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5491.size=min 256 (1562275-256*(5472+19))
              have he : min 256 (1562275-256*(5472+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5491_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5492.size=min 256 (1562275-256*(5472+20))
              have he : min 256 (1562275-256*(5472+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5492_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5493.size=min 256 (1562275-256*(5472+21))
              have he : min 256 (1562275-256*(5472+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5493_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5494.size=min 256 (1562275-256*(5472+22))
              have he : min 256 (1562275-256*(5472+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5494_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5495.size=min 256 (1562275-256*(5472+23))
              have he : min 256 (1562275-256*(5472+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5495_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5496.size=min 256 (1562275-256*(5472+24))
              have he : min 256 (1562275-256*(5472+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5496_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5497.size=min 256 (1562275-256*(5472+25))
              have he : min 256 (1562275-256*(5472+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5497_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5498.size=min 256 (1562275-256*(5472+26))
              have he : min 256 (1562275-256*(5472+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5498_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5499.size=min 256 (1562275-256*(5472+27))
              have he : min 256 (1562275-256*(5472+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5499_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5500.size=min 256 (1562275-256*(5472+28))
              have he : min 256 (1562275-256*(5472+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5500_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5501.size=min 256 (1562275-256*(5472+29))
              have he : min 256 (1562275-256*(5472+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5501_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5502.size=min 256 (1562275-256*(5472+30))
              have he : min 256 (1562275-256*(5472+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5502_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5503.size=min 256 (1562275-256*(5472+31))
              have he : min 256 (1562275-256*(5472+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5503_size_checked
  ·
    have he : 1562275≤256*(5472+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00171Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00171_boundary (b : Nat) (hb : b<32) (hpos : 0<5472+b) (hactive : 256*(5472+b)<1562275) :
    ((if b=0 then rawPart00171Previous else rawPart00171Lookup (b-1))[255]!).singletonWord <
      ((rawPart00171Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5471[255]!).singletonWord<(rawFrame00Block5472[0]!).singletonWord
            have hs : rawFrame00Block5471.size=256 := beq_iff_eq.mp rawFrame00Block5471_size_checked
            have hh := of_decide_eq_true rawFrame00Block5472_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5472[255]!).singletonWord<(rawFrame00Block5473[0]!).singletonWord
            have hs : rawFrame00Block5472.size=256 := beq_iff_eq.mp rawFrame00Block5472_size_checked
            have hh := of_decide_eq_true rawFrame00Block5473_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5473[255]!).singletonWord<(rawFrame00Block5474[0]!).singletonWord
            have hs : rawFrame00Block5473.size=256 := beq_iff_eq.mp rawFrame00Block5473_size_checked
            have hh := of_decide_eq_true rawFrame00Block5474_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5474[255]!).singletonWord<(rawFrame00Block5475[0]!).singletonWord
            have hs : rawFrame00Block5474.size=256 := beq_iff_eq.mp rawFrame00Block5474_size_checked
            have hh := of_decide_eq_true rawFrame00Block5475_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5475[255]!).singletonWord<(rawFrame00Block5476[0]!).singletonWord
            have hs : rawFrame00Block5475.size=256 := beq_iff_eq.mp rawFrame00Block5475_size_checked
            have hh := of_decide_eq_true rawFrame00Block5476_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5476[255]!).singletonWord<(rawFrame00Block5477[0]!).singletonWord
            have hs : rawFrame00Block5476.size=256 := beq_iff_eq.mp rawFrame00Block5476_size_checked
            have hh := of_decide_eq_true rawFrame00Block5477_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5477[255]!).singletonWord<(rawFrame00Block5478[0]!).singletonWord
            have hs : rawFrame00Block5477.size=256 := beq_iff_eq.mp rawFrame00Block5477_size_checked
            have hh := of_decide_eq_true rawFrame00Block5478_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5478[255]!).singletonWord<(rawFrame00Block5479[0]!).singletonWord
            have hs : rawFrame00Block5478.size=256 := beq_iff_eq.mp rawFrame00Block5478_size_checked
            have hh := of_decide_eq_true rawFrame00Block5479_boundary_checked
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
            change (rawFrame00Block5479[255]!).singletonWord<(rawFrame00Block5480[0]!).singletonWord
            have hs : rawFrame00Block5479.size=256 := beq_iff_eq.mp rawFrame00Block5479_size_checked
            have hh := of_decide_eq_true rawFrame00Block5480_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5480[255]!).singletonWord<(rawFrame00Block5481[0]!).singletonWord
            have hs : rawFrame00Block5480.size=256 := beq_iff_eq.mp rawFrame00Block5480_size_checked
            have hh := of_decide_eq_true rawFrame00Block5481_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5481[255]!).singletonWord<(rawFrame00Block5482[0]!).singletonWord
            have hs : rawFrame00Block5481.size=256 := beq_iff_eq.mp rawFrame00Block5481_size_checked
            have hh := of_decide_eq_true rawFrame00Block5482_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5482[255]!).singletonWord<(rawFrame00Block5483[0]!).singletonWord
            have hs : rawFrame00Block5482.size=256 := beq_iff_eq.mp rawFrame00Block5482_size_checked
            have hh := of_decide_eq_true rawFrame00Block5483_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5483[255]!).singletonWord<(rawFrame00Block5484[0]!).singletonWord
            have hs : rawFrame00Block5483.size=256 := beq_iff_eq.mp rawFrame00Block5483_size_checked
            have hh := of_decide_eq_true rawFrame00Block5484_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5484[255]!).singletonWord<(rawFrame00Block5485[0]!).singletonWord
            have hs : rawFrame00Block5484.size=256 := beq_iff_eq.mp rawFrame00Block5484_size_checked
            have hh := of_decide_eq_true rawFrame00Block5485_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5485[255]!).singletonWord<(rawFrame00Block5486[0]!).singletonWord
            have hs : rawFrame00Block5485.size=256 := beq_iff_eq.mp rawFrame00Block5485_size_checked
            have hh := of_decide_eq_true rawFrame00Block5486_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5486[255]!).singletonWord<(rawFrame00Block5487[0]!).singletonWord
            have hs : rawFrame00Block5486.size=256 := beq_iff_eq.mp rawFrame00Block5486_size_checked
            have hh := of_decide_eq_true rawFrame00Block5487_boundary_checked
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
            change (rawFrame00Block5487[255]!).singletonWord<(rawFrame00Block5488[0]!).singletonWord
            have hs : rawFrame00Block5487.size=256 := beq_iff_eq.mp rawFrame00Block5487_size_checked
            have hh := of_decide_eq_true rawFrame00Block5488_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5488[255]!).singletonWord<(rawFrame00Block5489[0]!).singletonWord
            have hs : rawFrame00Block5488.size=256 := beq_iff_eq.mp rawFrame00Block5488_size_checked
            have hh := of_decide_eq_true rawFrame00Block5489_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5489[255]!).singletonWord<(rawFrame00Block5490[0]!).singletonWord
            have hs : rawFrame00Block5489.size=256 := beq_iff_eq.mp rawFrame00Block5489_size_checked
            have hh := of_decide_eq_true rawFrame00Block5490_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5490[255]!).singletonWord<(rawFrame00Block5491[0]!).singletonWord
            have hs : rawFrame00Block5490.size=256 := beq_iff_eq.mp rawFrame00Block5490_size_checked
            have hh := of_decide_eq_true rawFrame00Block5491_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5491[255]!).singletonWord<(rawFrame00Block5492[0]!).singletonWord
            have hs : rawFrame00Block5491.size=256 := beq_iff_eq.mp rawFrame00Block5491_size_checked
            have hh := of_decide_eq_true rawFrame00Block5492_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5492[255]!).singletonWord<(rawFrame00Block5493[0]!).singletonWord
            have hs : rawFrame00Block5492.size=256 := beq_iff_eq.mp rawFrame00Block5492_size_checked
            have hh := of_decide_eq_true rawFrame00Block5493_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5493[255]!).singletonWord<(rawFrame00Block5494[0]!).singletonWord
            have hs : rawFrame00Block5493.size=256 := beq_iff_eq.mp rawFrame00Block5493_size_checked
            have hh := of_decide_eq_true rawFrame00Block5494_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5494[255]!).singletonWord<(rawFrame00Block5495[0]!).singletonWord
            have hs : rawFrame00Block5494.size=256 := beq_iff_eq.mp rawFrame00Block5494_size_checked
            have hh := of_decide_eq_true rawFrame00Block5495_boundary_checked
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
            change (rawFrame00Block5495[255]!).singletonWord<(rawFrame00Block5496[0]!).singletonWord
            have hs : rawFrame00Block5495.size=256 := beq_iff_eq.mp rawFrame00Block5495_size_checked
            have hh := of_decide_eq_true rawFrame00Block5496_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5496[255]!).singletonWord<(rawFrame00Block5497[0]!).singletonWord
            have hs : rawFrame00Block5496.size=256 := beq_iff_eq.mp rawFrame00Block5496_size_checked
            have hh := of_decide_eq_true rawFrame00Block5497_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5497[255]!).singletonWord<(rawFrame00Block5498[0]!).singletonWord
            have hs : rawFrame00Block5497.size=256 := beq_iff_eq.mp rawFrame00Block5497_size_checked
            have hh := of_decide_eq_true rawFrame00Block5498_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5498[255]!).singletonWord<(rawFrame00Block5499[0]!).singletonWord
            have hs : rawFrame00Block5498.size=256 := beq_iff_eq.mp rawFrame00Block5498_size_checked
            have hh := of_decide_eq_true rawFrame00Block5499_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5499[255]!).singletonWord<(rawFrame00Block5500[0]!).singletonWord
            have hs : rawFrame00Block5499.size=256 := beq_iff_eq.mp rawFrame00Block5499_size_checked
            have hh := of_decide_eq_true rawFrame00Block5500_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5500[255]!).singletonWord<(rawFrame00Block5501[0]!).singletonWord
            have hs : rawFrame00Block5500.size=256 := beq_iff_eq.mp rawFrame00Block5500_size_checked
            have hh := of_decide_eq_true rawFrame00Block5501_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5501[255]!).singletonWord<(rawFrame00Block5502[0]!).singletonWord
            have hs : rawFrame00Block5501.size=256 := beq_iff_eq.mp rawFrame00Block5501_size_checked
            have hh := of_decide_eq_true rawFrame00Block5502_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5502[255]!).singletonWord<(rawFrame00Block5503[0]!).singletonWord
            have hs : rawFrame00Block5502.size=256 := beq_iff_eq.mp rawFrame00Block5502_size_checked
            have hh := of_decide_eq_true rawFrame00Block5503_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00171_checked
#print axioms RawPart00171_size
#print axioms RawPart00171_boundary

end TanukiP62.RawSyndromeCover.CertificateData
