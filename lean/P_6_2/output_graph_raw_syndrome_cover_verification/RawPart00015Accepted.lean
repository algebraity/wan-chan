import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00015Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part015Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part014Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00015_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00015Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0480=true
              exact rawFrame00Block0480_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0481=true
              exact rawFrame00Block0481_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0482=true
              exact rawFrame00Block0482_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0483=true
              exact rawFrame00Block0483_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0484=true
              exact rawFrame00Block0484_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0485=true
              exact rawFrame00Block0485_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0486=true
              exact rawFrame00Block0486_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0487=true
              exact rawFrame00Block0487_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0488=true
              exact rawFrame00Block0488_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0489=true
              exact rawFrame00Block0489_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0490=true
              exact rawFrame00Block0490_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0491=true
              exact rawFrame00Block0491_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0492=true
              exact rawFrame00Block0492_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0493=true
              exact rawFrame00Block0493_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0494=true
              exact rawFrame00Block0494_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0495=true
              exact rawFrame00Block0495_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0496=true
              exact rawFrame00Block0496_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0497=true
              exact rawFrame00Block0497_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0498=true
              exact rawFrame00Block0498_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0499=true
              exact rawFrame00Block0499_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0500=true
              exact rawFrame00Block0500_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0501=true
              exact rawFrame00Block0501_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0502=true
              exact rawFrame00Block0502_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0503=true
              exact rawFrame00Block0503_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0504=true
              exact rawFrame00Block0504_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0505=true
              exact rawFrame00Block0505_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0506=true
              exact rawFrame00Block0506_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0507=true
              exact rawFrame00Block0507_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0508=true
              exact rawFrame00Block0508_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0509=true
              exact rawFrame00Block0509_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0510=true
              exact rawFrame00Block0510_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0511=true
              exact rawFrame00Block0511_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00015Lookup b)=true
    rw [show rawPart00015Lookup b=#[] by simp only [rawPart00015Lookup,if_neg hc]]
    rfl

theorem RawPart00015_size (b : Nat) (hb : b<32) : (rawPart00015Lookup b).size=min 256 (1562275-256*(480+b)) := by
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
              change rawFrame00Block0480.size=min 256 (1562275-256*(480+0))
              have he : min 256 (1562275-256*(480+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0480_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0481.size=min 256 (1562275-256*(480+1))
              have he : min 256 (1562275-256*(480+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0481_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0482.size=min 256 (1562275-256*(480+2))
              have he : min 256 (1562275-256*(480+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0482_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0483.size=min 256 (1562275-256*(480+3))
              have he : min 256 (1562275-256*(480+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0483_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0484.size=min 256 (1562275-256*(480+4))
              have he : min 256 (1562275-256*(480+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0484_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0485.size=min 256 (1562275-256*(480+5))
              have he : min 256 (1562275-256*(480+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0485_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0486.size=min 256 (1562275-256*(480+6))
              have he : min 256 (1562275-256*(480+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0486_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0487.size=min 256 (1562275-256*(480+7))
              have he : min 256 (1562275-256*(480+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0487_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0488.size=min 256 (1562275-256*(480+8))
              have he : min 256 (1562275-256*(480+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0488_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0489.size=min 256 (1562275-256*(480+9))
              have he : min 256 (1562275-256*(480+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0489_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0490.size=min 256 (1562275-256*(480+10))
              have he : min 256 (1562275-256*(480+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0490_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0491.size=min 256 (1562275-256*(480+11))
              have he : min 256 (1562275-256*(480+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0491_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0492.size=min 256 (1562275-256*(480+12))
              have he : min 256 (1562275-256*(480+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0492_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0493.size=min 256 (1562275-256*(480+13))
              have he : min 256 (1562275-256*(480+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0493_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0494.size=min 256 (1562275-256*(480+14))
              have he : min 256 (1562275-256*(480+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0494_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0495.size=min 256 (1562275-256*(480+15))
              have he : min 256 (1562275-256*(480+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0495_size_checked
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
              change rawFrame00Block0496.size=min 256 (1562275-256*(480+16))
              have he : min 256 (1562275-256*(480+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0496_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0497.size=min 256 (1562275-256*(480+17))
              have he : min 256 (1562275-256*(480+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0497_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0498.size=min 256 (1562275-256*(480+18))
              have he : min 256 (1562275-256*(480+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0498_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0499.size=min 256 (1562275-256*(480+19))
              have he : min 256 (1562275-256*(480+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0499_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0500.size=min 256 (1562275-256*(480+20))
              have he : min 256 (1562275-256*(480+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0500_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0501.size=min 256 (1562275-256*(480+21))
              have he : min 256 (1562275-256*(480+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0501_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0502.size=min 256 (1562275-256*(480+22))
              have he : min 256 (1562275-256*(480+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0502_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0503.size=min 256 (1562275-256*(480+23))
              have he : min 256 (1562275-256*(480+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0503_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0504.size=min 256 (1562275-256*(480+24))
              have he : min 256 (1562275-256*(480+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0504_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0505.size=min 256 (1562275-256*(480+25))
              have he : min 256 (1562275-256*(480+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0505_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0506.size=min 256 (1562275-256*(480+26))
              have he : min 256 (1562275-256*(480+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0506_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0507.size=min 256 (1562275-256*(480+27))
              have he : min 256 (1562275-256*(480+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0507_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0508.size=min 256 (1562275-256*(480+28))
              have he : min 256 (1562275-256*(480+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0508_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0509.size=min 256 (1562275-256*(480+29))
              have he : min 256 (1562275-256*(480+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0509_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0510.size=min 256 (1562275-256*(480+30))
              have he : min 256 (1562275-256*(480+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0510_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0511.size=min 256 (1562275-256*(480+31))
              have he : min 256 (1562275-256*(480+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0511_size_checked
  ·
    have he : 1562275≤256*(480+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00015Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00015_boundary (b : Nat) (hb : b<32) (hpos : 0<480+b) (hactive : 256*(480+b)<1562275) :
    ((if b=0 then rawPart00015Previous else rawPart00015Lookup (b-1))[255]!).singletonWord <
      ((rawPart00015Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0479[255]!).singletonWord<(rawFrame00Block0480[0]!).singletonWord
            have hs : rawFrame00Block0479.size=256 := beq_iff_eq.mp rawFrame00Block0479_size_checked
            have hh := of_decide_eq_true rawFrame00Block0480_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0480[255]!).singletonWord<(rawFrame00Block0481[0]!).singletonWord
            have hs : rawFrame00Block0480.size=256 := beq_iff_eq.mp rawFrame00Block0480_size_checked
            have hh := of_decide_eq_true rawFrame00Block0481_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0481[255]!).singletonWord<(rawFrame00Block0482[0]!).singletonWord
            have hs : rawFrame00Block0481.size=256 := beq_iff_eq.mp rawFrame00Block0481_size_checked
            have hh := of_decide_eq_true rawFrame00Block0482_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0482[255]!).singletonWord<(rawFrame00Block0483[0]!).singletonWord
            have hs : rawFrame00Block0482.size=256 := beq_iff_eq.mp rawFrame00Block0482_size_checked
            have hh := of_decide_eq_true rawFrame00Block0483_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0483[255]!).singletonWord<(rawFrame00Block0484[0]!).singletonWord
            have hs : rawFrame00Block0483.size=256 := beq_iff_eq.mp rawFrame00Block0483_size_checked
            have hh := of_decide_eq_true rawFrame00Block0484_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0484[255]!).singletonWord<(rawFrame00Block0485[0]!).singletonWord
            have hs : rawFrame00Block0484.size=256 := beq_iff_eq.mp rawFrame00Block0484_size_checked
            have hh := of_decide_eq_true rawFrame00Block0485_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0485[255]!).singletonWord<(rawFrame00Block0486[0]!).singletonWord
            have hs : rawFrame00Block0485.size=256 := beq_iff_eq.mp rawFrame00Block0485_size_checked
            have hh := of_decide_eq_true rawFrame00Block0486_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0486[255]!).singletonWord<(rawFrame00Block0487[0]!).singletonWord
            have hs : rawFrame00Block0486.size=256 := beq_iff_eq.mp rawFrame00Block0486_size_checked
            have hh := of_decide_eq_true rawFrame00Block0487_boundary_checked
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
            change (rawFrame00Block0487[255]!).singletonWord<(rawFrame00Block0488[0]!).singletonWord
            have hs : rawFrame00Block0487.size=256 := beq_iff_eq.mp rawFrame00Block0487_size_checked
            have hh := of_decide_eq_true rawFrame00Block0488_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0488[255]!).singletonWord<(rawFrame00Block0489[0]!).singletonWord
            have hs : rawFrame00Block0488.size=256 := beq_iff_eq.mp rawFrame00Block0488_size_checked
            have hh := of_decide_eq_true rawFrame00Block0489_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0489[255]!).singletonWord<(rawFrame00Block0490[0]!).singletonWord
            have hs : rawFrame00Block0489.size=256 := beq_iff_eq.mp rawFrame00Block0489_size_checked
            have hh := of_decide_eq_true rawFrame00Block0490_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0490[255]!).singletonWord<(rawFrame00Block0491[0]!).singletonWord
            have hs : rawFrame00Block0490.size=256 := beq_iff_eq.mp rawFrame00Block0490_size_checked
            have hh := of_decide_eq_true rawFrame00Block0491_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0491[255]!).singletonWord<(rawFrame00Block0492[0]!).singletonWord
            have hs : rawFrame00Block0491.size=256 := beq_iff_eq.mp rawFrame00Block0491_size_checked
            have hh := of_decide_eq_true rawFrame00Block0492_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0492[255]!).singletonWord<(rawFrame00Block0493[0]!).singletonWord
            have hs : rawFrame00Block0492.size=256 := beq_iff_eq.mp rawFrame00Block0492_size_checked
            have hh := of_decide_eq_true rawFrame00Block0493_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0493[255]!).singletonWord<(rawFrame00Block0494[0]!).singletonWord
            have hs : rawFrame00Block0493.size=256 := beq_iff_eq.mp rawFrame00Block0493_size_checked
            have hh := of_decide_eq_true rawFrame00Block0494_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0494[255]!).singletonWord<(rawFrame00Block0495[0]!).singletonWord
            have hs : rawFrame00Block0494.size=256 := beq_iff_eq.mp rawFrame00Block0494_size_checked
            have hh := of_decide_eq_true rawFrame00Block0495_boundary_checked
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
            change (rawFrame00Block0495[255]!).singletonWord<(rawFrame00Block0496[0]!).singletonWord
            have hs : rawFrame00Block0495.size=256 := beq_iff_eq.mp rawFrame00Block0495_size_checked
            have hh := of_decide_eq_true rawFrame00Block0496_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0496[255]!).singletonWord<(rawFrame00Block0497[0]!).singletonWord
            have hs : rawFrame00Block0496.size=256 := beq_iff_eq.mp rawFrame00Block0496_size_checked
            have hh := of_decide_eq_true rawFrame00Block0497_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0497[255]!).singletonWord<(rawFrame00Block0498[0]!).singletonWord
            have hs : rawFrame00Block0497.size=256 := beq_iff_eq.mp rawFrame00Block0497_size_checked
            have hh := of_decide_eq_true rawFrame00Block0498_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0498[255]!).singletonWord<(rawFrame00Block0499[0]!).singletonWord
            have hs : rawFrame00Block0498.size=256 := beq_iff_eq.mp rawFrame00Block0498_size_checked
            have hh := of_decide_eq_true rawFrame00Block0499_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0499[255]!).singletonWord<(rawFrame00Block0500[0]!).singletonWord
            have hs : rawFrame00Block0499.size=256 := beq_iff_eq.mp rawFrame00Block0499_size_checked
            have hh := of_decide_eq_true rawFrame00Block0500_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0500[255]!).singletonWord<(rawFrame00Block0501[0]!).singletonWord
            have hs : rawFrame00Block0500.size=256 := beq_iff_eq.mp rawFrame00Block0500_size_checked
            have hh := of_decide_eq_true rawFrame00Block0501_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0501[255]!).singletonWord<(rawFrame00Block0502[0]!).singletonWord
            have hs : rawFrame00Block0501.size=256 := beq_iff_eq.mp rawFrame00Block0501_size_checked
            have hh := of_decide_eq_true rawFrame00Block0502_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0502[255]!).singletonWord<(rawFrame00Block0503[0]!).singletonWord
            have hs : rawFrame00Block0502.size=256 := beq_iff_eq.mp rawFrame00Block0502_size_checked
            have hh := of_decide_eq_true rawFrame00Block0503_boundary_checked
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
            change (rawFrame00Block0503[255]!).singletonWord<(rawFrame00Block0504[0]!).singletonWord
            have hs : rawFrame00Block0503.size=256 := beq_iff_eq.mp rawFrame00Block0503_size_checked
            have hh := of_decide_eq_true rawFrame00Block0504_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0504[255]!).singletonWord<(rawFrame00Block0505[0]!).singletonWord
            have hs : rawFrame00Block0504.size=256 := beq_iff_eq.mp rawFrame00Block0504_size_checked
            have hh := of_decide_eq_true rawFrame00Block0505_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0505[255]!).singletonWord<(rawFrame00Block0506[0]!).singletonWord
            have hs : rawFrame00Block0505.size=256 := beq_iff_eq.mp rawFrame00Block0505_size_checked
            have hh := of_decide_eq_true rawFrame00Block0506_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0506[255]!).singletonWord<(rawFrame00Block0507[0]!).singletonWord
            have hs : rawFrame00Block0506.size=256 := beq_iff_eq.mp rawFrame00Block0506_size_checked
            have hh := of_decide_eq_true rawFrame00Block0507_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0507[255]!).singletonWord<(rawFrame00Block0508[0]!).singletonWord
            have hs : rawFrame00Block0507.size=256 := beq_iff_eq.mp rawFrame00Block0507_size_checked
            have hh := of_decide_eq_true rawFrame00Block0508_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0508[255]!).singletonWord<(rawFrame00Block0509[0]!).singletonWord
            have hs : rawFrame00Block0508.size=256 := beq_iff_eq.mp rawFrame00Block0508_size_checked
            have hh := of_decide_eq_true rawFrame00Block0509_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0509[255]!).singletonWord<(rawFrame00Block0510[0]!).singletonWord
            have hs : rawFrame00Block0509.size=256 := beq_iff_eq.mp rawFrame00Block0509_size_checked
            have hh := of_decide_eq_true rawFrame00Block0510_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0510[255]!).singletonWord<(rawFrame00Block0511[0]!).singletonWord
            have hs : rawFrame00Block0510.size=256 := beq_iff_eq.mp rawFrame00Block0510_size_checked
            have hh := of_decide_eq_true rawFrame00Block0511_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00015_checked
#print axioms RawPart00015_size
#print axioms RawPart00015_boundary

end TanukiP62.RawSyndromeCover.CertificateData
