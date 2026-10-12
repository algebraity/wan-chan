import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00172Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part172Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part171Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00172_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00172Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5504=true
              exact rawFrame00Block5504_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5505=true
              exact rawFrame00Block5505_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5506=true
              exact rawFrame00Block5506_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5507=true
              exact rawFrame00Block5507_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5508=true
              exact rawFrame00Block5508_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5509=true
              exact rawFrame00Block5509_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5510=true
              exact rawFrame00Block5510_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5511=true
              exact rawFrame00Block5511_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5512=true
              exact rawFrame00Block5512_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5513=true
              exact rawFrame00Block5513_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5514=true
              exact rawFrame00Block5514_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5515=true
              exact rawFrame00Block5515_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5516=true
              exact rawFrame00Block5516_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5517=true
              exact rawFrame00Block5517_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5518=true
              exact rawFrame00Block5518_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5519=true
              exact rawFrame00Block5519_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5520=true
              exact rawFrame00Block5520_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5521=true
              exact rawFrame00Block5521_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5522=true
              exact rawFrame00Block5522_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5523=true
              exact rawFrame00Block5523_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5524=true
              exact rawFrame00Block5524_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5525=true
              exact rawFrame00Block5525_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5526=true
              exact rawFrame00Block5526_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5527=true
              exact rawFrame00Block5527_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5528=true
              exact rawFrame00Block5528_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5529=true
              exact rawFrame00Block5529_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5530=true
              exact rawFrame00Block5530_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5531=true
              exact rawFrame00Block5531_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5532=true
              exact rawFrame00Block5532_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5533=true
              exact rawFrame00Block5533_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5534=true
              exact rawFrame00Block5534_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5535=true
              exact rawFrame00Block5535_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00172Lookup b)=true
    rw [show rawPart00172Lookup b=#[] by simp only [rawPart00172Lookup,if_neg hc]]
    rfl

theorem RawPart00172_size (b : Nat) (hb : b<32) : (rawPart00172Lookup b).size=min 256 (1562275-256*(5504+b)) := by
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
              change rawFrame00Block5504.size=min 256 (1562275-256*(5504+0))
              have he : min 256 (1562275-256*(5504+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5504_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5505.size=min 256 (1562275-256*(5504+1))
              have he : min 256 (1562275-256*(5504+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5505_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5506.size=min 256 (1562275-256*(5504+2))
              have he : min 256 (1562275-256*(5504+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5506_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5507.size=min 256 (1562275-256*(5504+3))
              have he : min 256 (1562275-256*(5504+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5507_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5508.size=min 256 (1562275-256*(5504+4))
              have he : min 256 (1562275-256*(5504+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5508_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5509.size=min 256 (1562275-256*(5504+5))
              have he : min 256 (1562275-256*(5504+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5509_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5510.size=min 256 (1562275-256*(5504+6))
              have he : min 256 (1562275-256*(5504+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5510_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5511.size=min 256 (1562275-256*(5504+7))
              have he : min 256 (1562275-256*(5504+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5511_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5512.size=min 256 (1562275-256*(5504+8))
              have he : min 256 (1562275-256*(5504+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5512_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5513.size=min 256 (1562275-256*(5504+9))
              have he : min 256 (1562275-256*(5504+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5513_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5514.size=min 256 (1562275-256*(5504+10))
              have he : min 256 (1562275-256*(5504+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5514_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5515.size=min 256 (1562275-256*(5504+11))
              have he : min 256 (1562275-256*(5504+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5515_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5516.size=min 256 (1562275-256*(5504+12))
              have he : min 256 (1562275-256*(5504+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5516_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5517.size=min 256 (1562275-256*(5504+13))
              have he : min 256 (1562275-256*(5504+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5517_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5518.size=min 256 (1562275-256*(5504+14))
              have he : min 256 (1562275-256*(5504+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5518_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5519.size=min 256 (1562275-256*(5504+15))
              have he : min 256 (1562275-256*(5504+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5519_size_checked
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
              change rawFrame00Block5520.size=min 256 (1562275-256*(5504+16))
              have he : min 256 (1562275-256*(5504+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5520_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5521.size=min 256 (1562275-256*(5504+17))
              have he : min 256 (1562275-256*(5504+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5521_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5522.size=min 256 (1562275-256*(5504+18))
              have he : min 256 (1562275-256*(5504+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5522_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5523.size=min 256 (1562275-256*(5504+19))
              have he : min 256 (1562275-256*(5504+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5523_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5524.size=min 256 (1562275-256*(5504+20))
              have he : min 256 (1562275-256*(5504+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5524_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5525.size=min 256 (1562275-256*(5504+21))
              have he : min 256 (1562275-256*(5504+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5525_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5526.size=min 256 (1562275-256*(5504+22))
              have he : min 256 (1562275-256*(5504+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5526_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5527.size=min 256 (1562275-256*(5504+23))
              have he : min 256 (1562275-256*(5504+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5527_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5528.size=min 256 (1562275-256*(5504+24))
              have he : min 256 (1562275-256*(5504+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5528_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5529.size=min 256 (1562275-256*(5504+25))
              have he : min 256 (1562275-256*(5504+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5529_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5530.size=min 256 (1562275-256*(5504+26))
              have he : min 256 (1562275-256*(5504+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5530_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5531.size=min 256 (1562275-256*(5504+27))
              have he : min 256 (1562275-256*(5504+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5531_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5532.size=min 256 (1562275-256*(5504+28))
              have he : min 256 (1562275-256*(5504+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5532_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5533.size=min 256 (1562275-256*(5504+29))
              have he : min 256 (1562275-256*(5504+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5533_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5534.size=min 256 (1562275-256*(5504+30))
              have he : min 256 (1562275-256*(5504+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5534_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5535.size=min 256 (1562275-256*(5504+31))
              have he : min 256 (1562275-256*(5504+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5535_size_checked
  ·
    have he : 1562275≤256*(5504+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00172Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00172_boundary (b : Nat) (hb : b<32) (hpos : 0<5504+b) (hactive : 256*(5504+b)<1562275) :
    ((if b=0 then rawPart00172Previous else rawPart00172Lookup (b-1))[255]!).singletonWord <
      ((rawPart00172Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5503[255]!).singletonWord<(rawFrame00Block5504[0]!).singletonWord
            have hs : rawFrame00Block5503.size=256 := beq_iff_eq.mp rawFrame00Block5503_size_checked
            have hh := of_decide_eq_true rawFrame00Block5504_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5504[255]!).singletonWord<(rawFrame00Block5505[0]!).singletonWord
            have hs : rawFrame00Block5504.size=256 := beq_iff_eq.mp rawFrame00Block5504_size_checked
            have hh := of_decide_eq_true rawFrame00Block5505_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5505[255]!).singletonWord<(rawFrame00Block5506[0]!).singletonWord
            have hs : rawFrame00Block5505.size=256 := beq_iff_eq.mp rawFrame00Block5505_size_checked
            have hh := of_decide_eq_true rawFrame00Block5506_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5506[255]!).singletonWord<(rawFrame00Block5507[0]!).singletonWord
            have hs : rawFrame00Block5506.size=256 := beq_iff_eq.mp rawFrame00Block5506_size_checked
            have hh := of_decide_eq_true rawFrame00Block5507_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5507[255]!).singletonWord<(rawFrame00Block5508[0]!).singletonWord
            have hs : rawFrame00Block5507.size=256 := beq_iff_eq.mp rawFrame00Block5507_size_checked
            have hh := of_decide_eq_true rawFrame00Block5508_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5508[255]!).singletonWord<(rawFrame00Block5509[0]!).singletonWord
            have hs : rawFrame00Block5508.size=256 := beq_iff_eq.mp rawFrame00Block5508_size_checked
            have hh := of_decide_eq_true rawFrame00Block5509_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5509[255]!).singletonWord<(rawFrame00Block5510[0]!).singletonWord
            have hs : rawFrame00Block5509.size=256 := beq_iff_eq.mp rawFrame00Block5509_size_checked
            have hh := of_decide_eq_true rawFrame00Block5510_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5510[255]!).singletonWord<(rawFrame00Block5511[0]!).singletonWord
            have hs : rawFrame00Block5510.size=256 := beq_iff_eq.mp rawFrame00Block5510_size_checked
            have hh := of_decide_eq_true rawFrame00Block5511_boundary_checked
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
            change (rawFrame00Block5511[255]!).singletonWord<(rawFrame00Block5512[0]!).singletonWord
            have hs : rawFrame00Block5511.size=256 := beq_iff_eq.mp rawFrame00Block5511_size_checked
            have hh := of_decide_eq_true rawFrame00Block5512_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5512[255]!).singletonWord<(rawFrame00Block5513[0]!).singletonWord
            have hs : rawFrame00Block5512.size=256 := beq_iff_eq.mp rawFrame00Block5512_size_checked
            have hh := of_decide_eq_true rawFrame00Block5513_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5513[255]!).singletonWord<(rawFrame00Block5514[0]!).singletonWord
            have hs : rawFrame00Block5513.size=256 := beq_iff_eq.mp rawFrame00Block5513_size_checked
            have hh := of_decide_eq_true rawFrame00Block5514_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5514[255]!).singletonWord<(rawFrame00Block5515[0]!).singletonWord
            have hs : rawFrame00Block5514.size=256 := beq_iff_eq.mp rawFrame00Block5514_size_checked
            have hh := of_decide_eq_true rawFrame00Block5515_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5515[255]!).singletonWord<(rawFrame00Block5516[0]!).singletonWord
            have hs : rawFrame00Block5515.size=256 := beq_iff_eq.mp rawFrame00Block5515_size_checked
            have hh := of_decide_eq_true rawFrame00Block5516_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5516[255]!).singletonWord<(rawFrame00Block5517[0]!).singletonWord
            have hs : rawFrame00Block5516.size=256 := beq_iff_eq.mp rawFrame00Block5516_size_checked
            have hh := of_decide_eq_true rawFrame00Block5517_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5517[255]!).singletonWord<(rawFrame00Block5518[0]!).singletonWord
            have hs : rawFrame00Block5517.size=256 := beq_iff_eq.mp rawFrame00Block5517_size_checked
            have hh := of_decide_eq_true rawFrame00Block5518_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5518[255]!).singletonWord<(rawFrame00Block5519[0]!).singletonWord
            have hs : rawFrame00Block5518.size=256 := beq_iff_eq.mp rawFrame00Block5518_size_checked
            have hh := of_decide_eq_true rawFrame00Block5519_boundary_checked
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
            change (rawFrame00Block5519[255]!).singletonWord<(rawFrame00Block5520[0]!).singletonWord
            have hs : rawFrame00Block5519.size=256 := beq_iff_eq.mp rawFrame00Block5519_size_checked
            have hh := of_decide_eq_true rawFrame00Block5520_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5520[255]!).singletonWord<(rawFrame00Block5521[0]!).singletonWord
            have hs : rawFrame00Block5520.size=256 := beq_iff_eq.mp rawFrame00Block5520_size_checked
            have hh := of_decide_eq_true rawFrame00Block5521_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5521[255]!).singletonWord<(rawFrame00Block5522[0]!).singletonWord
            have hs : rawFrame00Block5521.size=256 := beq_iff_eq.mp rawFrame00Block5521_size_checked
            have hh := of_decide_eq_true rawFrame00Block5522_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5522[255]!).singletonWord<(rawFrame00Block5523[0]!).singletonWord
            have hs : rawFrame00Block5522.size=256 := beq_iff_eq.mp rawFrame00Block5522_size_checked
            have hh := of_decide_eq_true rawFrame00Block5523_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5523[255]!).singletonWord<(rawFrame00Block5524[0]!).singletonWord
            have hs : rawFrame00Block5523.size=256 := beq_iff_eq.mp rawFrame00Block5523_size_checked
            have hh := of_decide_eq_true rawFrame00Block5524_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5524[255]!).singletonWord<(rawFrame00Block5525[0]!).singletonWord
            have hs : rawFrame00Block5524.size=256 := beq_iff_eq.mp rawFrame00Block5524_size_checked
            have hh := of_decide_eq_true rawFrame00Block5525_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5525[255]!).singletonWord<(rawFrame00Block5526[0]!).singletonWord
            have hs : rawFrame00Block5525.size=256 := beq_iff_eq.mp rawFrame00Block5525_size_checked
            have hh := of_decide_eq_true rawFrame00Block5526_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5526[255]!).singletonWord<(rawFrame00Block5527[0]!).singletonWord
            have hs : rawFrame00Block5526.size=256 := beq_iff_eq.mp rawFrame00Block5526_size_checked
            have hh := of_decide_eq_true rawFrame00Block5527_boundary_checked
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
            change (rawFrame00Block5527[255]!).singletonWord<(rawFrame00Block5528[0]!).singletonWord
            have hs : rawFrame00Block5527.size=256 := beq_iff_eq.mp rawFrame00Block5527_size_checked
            have hh := of_decide_eq_true rawFrame00Block5528_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5528[255]!).singletonWord<(rawFrame00Block5529[0]!).singletonWord
            have hs : rawFrame00Block5528.size=256 := beq_iff_eq.mp rawFrame00Block5528_size_checked
            have hh := of_decide_eq_true rawFrame00Block5529_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5529[255]!).singletonWord<(rawFrame00Block5530[0]!).singletonWord
            have hs : rawFrame00Block5529.size=256 := beq_iff_eq.mp rawFrame00Block5529_size_checked
            have hh := of_decide_eq_true rawFrame00Block5530_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5530[255]!).singletonWord<(rawFrame00Block5531[0]!).singletonWord
            have hs : rawFrame00Block5530.size=256 := beq_iff_eq.mp rawFrame00Block5530_size_checked
            have hh := of_decide_eq_true rawFrame00Block5531_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5531[255]!).singletonWord<(rawFrame00Block5532[0]!).singletonWord
            have hs : rawFrame00Block5531.size=256 := beq_iff_eq.mp rawFrame00Block5531_size_checked
            have hh := of_decide_eq_true rawFrame00Block5532_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5532[255]!).singletonWord<(rawFrame00Block5533[0]!).singletonWord
            have hs : rawFrame00Block5532.size=256 := beq_iff_eq.mp rawFrame00Block5532_size_checked
            have hh := of_decide_eq_true rawFrame00Block5533_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5533[255]!).singletonWord<(rawFrame00Block5534[0]!).singletonWord
            have hs : rawFrame00Block5533.size=256 := beq_iff_eq.mp rawFrame00Block5533_size_checked
            have hh := of_decide_eq_true rawFrame00Block5534_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5534[255]!).singletonWord<(rawFrame00Block5535[0]!).singletonWord
            have hs : rawFrame00Block5534.size=256 := beq_iff_eq.mp rawFrame00Block5534_size_checked
            have hh := of_decide_eq_true rawFrame00Block5535_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00172_checked
#print axioms RawPart00172_size
#print axioms RawPart00172_boundary

end TanukiP62.RawSyndromeCover.CertificateData
