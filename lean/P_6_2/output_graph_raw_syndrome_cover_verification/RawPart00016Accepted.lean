import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00016Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part016Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part015Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00016_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00016Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0512=true
              exact rawFrame00Block0512_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0513=true
              exact rawFrame00Block0513_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0514=true
              exact rawFrame00Block0514_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0515=true
              exact rawFrame00Block0515_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0516=true
              exact rawFrame00Block0516_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0517=true
              exact rawFrame00Block0517_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0518=true
              exact rawFrame00Block0518_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0519=true
              exact rawFrame00Block0519_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0520=true
              exact rawFrame00Block0520_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0521=true
              exact rawFrame00Block0521_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0522=true
              exact rawFrame00Block0522_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0523=true
              exact rawFrame00Block0523_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0524=true
              exact rawFrame00Block0524_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0525=true
              exact rawFrame00Block0525_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0526=true
              exact rawFrame00Block0526_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0527=true
              exact rawFrame00Block0527_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0528=true
              exact rawFrame00Block0528_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0529=true
              exact rawFrame00Block0529_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0530=true
              exact rawFrame00Block0530_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0531=true
              exact rawFrame00Block0531_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0532=true
              exact rawFrame00Block0532_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0533=true
              exact rawFrame00Block0533_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0534=true
              exact rawFrame00Block0534_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0535=true
              exact rawFrame00Block0535_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0536=true
              exact rawFrame00Block0536_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0537=true
              exact rawFrame00Block0537_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0538=true
              exact rawFrame00Block0538_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0539=true
              exact rawFrame00Block0539_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0540=true
              exact rawFrame00Block0540_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0541=true
              exact rawFrame00Block0541_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0542=true
              exact rawFrame00Block0542_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0543=true
              exact rawFrame00Block0543_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00016Lookup b)=true
    rw [show rawPart00016Lookup b=#[] by simp only [rawPart00016Lookup,if_neg hc]]
    rfl

theorem RawPart00016_size (b : Nat) (hb : b<32) : (rawPart00016Lookup b).size=min 256 (1562275-256*(512+b)) := by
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
              change rawFrame00Block0512.size=min 256 (1562275-256*(512+0))
              have he : min 256 (1562275-256*(512+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0512_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0513.size=min 256 (1562275-256*(512+1))
              have he : min 256 (1562275-256*(512+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0513_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0514.size=min 256 (1562275-256*(512+2))
              have he : min 256 (1562275-256*(512+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0514_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0515.size=min 256 (1562275-256*(512+3))
              have he : min 256 (1562275-256*(512+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0515_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0516.size=min 256 (1562275-256*(512+4))
              have he : min 256 (1562275-256*(512+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0516_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0517.size=min 256 (1562275-256*(512+5))
              have he : min 256 (1562275-256*(512+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0517_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0518.size=min 256 (1562275-256*(512+6))
              have he : min 256 (1562275-256*(512+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0518_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0519.size=min 256 (1562275-256*(512+7))
              have he : min 256 (1562275-256*(512+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0519_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0520.size=min 256 (1562275-256*(512+8))
              have he : min 256 (1562275-256*(512+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0520_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0521.size=min 256 (1562275-256*(512+9))
              have he : min 256 (1562275-256*(512+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0521_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0522.size=min 256 (1562275-256*(512+10))
              have he : min 256 (1562275-256*(512+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0522_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0523.size=min 256 (1562275-256*(512+11))
              have he : min 256 (1562275-256*(512+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0523_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0524.size=min 256 (1562275-256*(512+12))
              have he : min 256 (1562275-256*(512+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0524_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0525.size=min 256 (1562275-256*(512+13))
              have he : min 256 (1562275-256*(512+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0525_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0526.size=min 256 (1562275-256*(512+14))
              have he : min 256 (1562275-256*(512+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0526_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0527.size=min 256 (1562275-256*(512+15))
              have he : min 256 (1562275-256*(512+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0527_size_checked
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
              change rawFrame00Block0528.size=min 256 (1562275-256*(512+16))
              have he : min 256 (1562275-256*(512+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0528_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0529.size=min 256 (1562275-256*(512+17))
              have he : min 256 (1562275-256*(512+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0529_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0530.size=min 256 (1562275-256*(512+18))
              have he : min 256 (1562275-256*(512+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0530_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0531.size=min 256 (1562275-256*(512+19))
              have he : min 256 (1562275-256*(512+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0531_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0532.size=min 256 (1562275-256*(512+20))
              have he : min 256 (1562275-256*(512+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0532_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0533.size=min 256 (1562275-256*(512+21))
              have he : min 256 (1562275-256*(512+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0533_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0534.size=min 256 (1562275-256*(512+22))
              have he : min 256 (1562275-256*(512+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0534_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0535.size=min 256 (1562275-256*(512+23))
              have he : min 256 (1562275-256*(512+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0535_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0536.size=min 256 (1562275-256*(512+24))
              have he : min 256 (1562275-256*(512+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0536_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0537.size=min 256 (1562275-256*(512+25))
              have he : min 256 (1562275-256*(512+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0537_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0538.size=min 256 (1562275-256*(512+26))
              have he : min 256 (1562275-256*(512+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0538_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0539.size=min 256 (1562275-256*(512+27))
              have he : min 256 (1562275-256*(512+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0539_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0540.size=min 256 (1562275-256*(512+28))
              have he : min 256 (1562275-256*(512+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0540_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0541.size=min 256 (1562275-256*(512+29))
              have he : min 256 (1562275-256*(512+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0541_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0542.size=min 256 (1562275-256*(512+30))
              have he : min 256 (1562275-256*(512+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0542_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0543.size=min 256 (1562275-256*(512+31))
              have he : min 256 (1562275-256*(512+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0543_size_checked
  ·
    have he : 1562275≤256*(512+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00016Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00016_boundary (b : Nat) (hb : b<32) (hpos : 0<512+b) (hactive : 256*(512+b)<1562275) :
    ((if b=0 then rawPart00016Previous else rawPart00016Lookup (b-1))[255]!).singletonWord <
      ((rawPart00016Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0511[255]!).singletonWord<(rawFrame00Block0512[0]!).singletonWord
            have hs : rawFrame00Block0511.size=256 := beq_iff_eq.mp rawFrame00Block0511_size_checked
            have hh := of_decide_eq_true rawFrame00Block0512_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0512[255]!).singletonWord<(rawFrame00Block0513[0]!).singletonWord
            have hs : rawFrame00Block0512.size=256 := beq_iff_eq.mp rawFrame00Block0512_size_checked
            have hh := of_decide_eq_true rawFrame00Block0513_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0513[255]!).singletonWord<(rawFrame00Block0514[0]!).singletonWord
            have hs : rawFrame00Block0513.size=256 := beq_iff_eq.mp rawFrame00Block0513_size_checked
            have hh := of_decide_eq_true rawFrame00Block0514_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0514[255]!).singletonWord<(rawFrame00Block0515[0]!).singletonWord
            have hs : rawFrame00Block0514.size=256 := beq_iff_eq.mp rawFrame00Block0514_size_checked
            have hh := of_decide_eq_true rawFrame00Block0515_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0515[255]!).singletonWord<(rawFrame00Block0516[0]!).singletonWord
            have hs : rawFrame00Block0515.size=256 := beq_iff_eq.mp rawFrame00Block0515_size_checked
            have hh := of_decide_eq_true rawFrame00Block0516_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0516[255]!).singletonWord<(rawFrame00Block0517[0]!).singletonWord
            have hs : rawFrame00Block0516.size=256 := beq_iff_eq.mp rawFrame00Block0516_size_checked
            have hh := of_decide_eq_true rawFrame00Block0517_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0517[255]!).singletonWord<(rawFrame00Block0518[0]!).singletonWord
            have hs : rawFrame00Block0517.size=256 := beq_iff_eq.mp rawFrame00Block0517_size_checked
            have hh := of_decide_eq_true rawFrame00Block0518_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0518[255]!).singletonWord<(rawFrame00Block0519[0]!).singletonWord
            have hs : rawFrame00Block0518.size=256 := beq_iff_eq.mp rawFrame00Block0518_size_checked
            have hh := of_decide_eq_true rawFrame00Block0519_boundary_checked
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
            change (rawFrame00Block0519[255]!).singletonWord<(rawFrame00Block0520[0]!).singletonWord
            have hs : rawFrame00Block0519.size=256 := beq_iff_eq.mp rawFrame00Block0519_size_checked
            have hh := of_decide_eq_true rawFrame00Block0520_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0520[255]!).singletonWord<(rawFrame00Block0521[0]!).singletonWord
            have hs : rawFrame00Block0520.size=256 := beq_iff_eq.mp rawFrame00Block0520_size_checked
            have hh := of_decide_eq_true rawFrame00Block0521_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0521[255]!).singletonWord<(rawFrame00Block0522[0]!).singletonWord
            have hs : rawFrame00Block0521.size=256 := beq_iff_eq.mp rawFrame00Block0521_size_checked
            have hh := of_decide_eq_true rawFrame00Block0522_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0522[255]!).singletonWord<(rawFrame00Block0523[0]!).singletonWord
            have hs : rawFrame00Block0522.size=256 := beq_iff_eq.mp rawFrame00Block0522_size_checked
            have hh := of_decide_eq_true rawFrame00Block0523_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0523[255]!).singletonWord<(rawFrame00Block0524[0]!).singletonWord
            have hs : rawFrame00Block0523.size=256 := beq_iff_eq.mp rawFrame00Block0523_size_checked
            have hh := of_decide_eq_true rawFrame00Block0524_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0524[255]!).singletonWord<(rawFrame00Block0525[0]!).singletonWord
            have hs : rawFrame00Block0524.size=256 := beq_iff_eq.mp rawFrame00Block0524_size_checked
            have hh := of_decide_eq_true rawFrame00Block0525_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0525[255]!).singletonWord<(rawFrame00Block0526[0]!).singletonWord
            have hs : rawFrame00Block0525.size=256 := beq_iff_eq.mp rawFrame00Block0525_size_checked
            have hh := of_decide_eq_true rawFrame00Block0526_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0526[255]!).singletonWord<(rawFrame00Block0527[0]!).singletonWord
            have hs : rawFrame00Block0526.size=256 := beq_iff_eq.mp rawFrame00Block0526_size_checked
            have hh := of_decide_eq_true rawFrame00Block0527_boundary_checked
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
            change (rawFrame00Block0527[255]!).singletonWord<(rawFrame00Block0528[0]!).singletonWord
            have hs : rawFrame00Block0527.size=256 := beq_iff_eq.mp rawFrame00Block0527_size_checked
            have hh := of_decide_eq_true rawFrame00Block0528_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0528[255]!).singletonWord<(rawFrame00Block0529[0]!).singletonWord
            have hs : rawFrame00Block0528.size=256 := beq_iff_eq.mp rawFrame00Block0528_size_checked
            have hh := of_decide_eq_true rawFrame00Block0529_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0529[255]!).singletonWord<(rawFrame00Block0530[0]!).singletonWord
            have hs : rawFrame00Block0529.size=256 := beq_iff_eq.mp rawFrame00Block0529_size_checked
            have hh := of_decide_eq_true rawFrame00Block0530_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0530[255]!).singletonWord<(rawFrame00Block0531[0]!).singletonWord
            have hs : rawFrame00Block0530.size=256 := beq_iff_eq.mp rawFrame00Block0530_size_checked
            have hh := of_decide_eq_true rawFrame00Block0531_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0531[255]!).singletonWord<(rawFrame00Block0532[0]!).singletonWord
            have hs : rawFrame00Block0531.size=256 := beq_iff_eq.mp rawFrame00Block0531_size_checked
            have hh := of_decide_eq_true rawFrame00Block0532_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0532[255]!).singletonWord<(rawFrame00Block0533[0]!).singletonWord
            have hs : rawFrame00Block0532.size=256 := beq_iff_eq.mp rawFrame00Block0532_size_checked
            have hh := of_decide_eq_true rawFrame00Block0533_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0533[255]!).singletonWord<(rawFrame00Block0534[0]!).singletonWord
            have hs : rawFrame00Block0533.size=256 := beq_iff_eq.mp rawFrame00Block0533_size_checked
            have hh := of_decide_eq_true rawFrame00Block0534_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0534[255]!).singletonWord<(rawFrame00Block0535[0]!).singletonWord
            have hs : rawFrame00Block0534.size=256 := beq_iff_eq.mp rawFrame00Block0534_size_checked
            have hh := of_decide_eq_true rawFrame00Block0535_boundary_checked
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
            change (rawFrame00Block0535[255]!).singletonWord<(rawFrame00Block0536[0]!).singletonWord
            have hs : rawFrame00Block0535.size=256 := beq_iff_eq.mp rawFrame00Block0535_size_checked
            have hh := of_decide_eq_true rawFrame00Block0536_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0536[255]!).singletonWord<(rawFrame00Block0537[0]!).singletonWord
            have hs : rawFrame00Block0536.size=256 := beq_iff_eq.mp rawFrame00Block0536_size_checked
            have hh := of_decide_eq_true rawFrame00Block0537_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0537[255]!).singletonWord<(rawFrame00Block0538[0]!).singletonWord
            have hs : rawFrame00Block0537.size=256 := beq_iff_eq.mp rawFrame00Block0537_size_checked
            have hh := of_decide_eq_true rawFrame00Block0538_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0538[255]!).singletonWord<(rawFrame00Block0539[0]!).singletonWord
            have hs : rawFrame00Block0538.size=256 := beq_iff_eq.mp rawFrame00Block0538_size_checked
            have hh := of_decide_eq_true rawFrame00Block0539_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0539[255]!).singletonWord<(rawFrame00Block0540[0]!).singletonWord
            have hs : rawFrame00Block0539.size=256 := beq_iff_eq.mp rawFrame00Block0539_size_checked
            have hh := of_decide_eq_true rawFrame00Block0540_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0540[255]!).singletonWord<(rawFrame00Block0541[0]!).singletonWord
            have hs : rawFrame00Block0540.size=256 := beq_iff_eq.mp rawFrame00Block0540_size_checked
            have hh := of_decide_eq_true rawFrame00Block0541_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0541[255]!).singletonWord<(rawFrame00Block0542[0]!).singletonWord
            have hs : rawFrame00Block0541.size=256 := beq_iff_eq.mp rawFrame00Block0541_size_checked
            have hh := of_decide_eq_true rawFrame00Block0542_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0542[255]!).singletonWord<(rawFrame00Block0543[0]!).singletonWord
            have hs : rawFrame00Block0542.size=256 := beq_iff_eq.mp rawFrame00Block0542_size_checked
            have hh := of_decide_eq_true rawFrame00Block0543_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00016_checked
#print axioms RawPart00016_size
#print axioms RawPart00016_boundary

end TanukiP62.RawSyndromeCover.CertificateData
