import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00140Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part140Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part139Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00140_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00140Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4480=true
              exact rawFrame00Block4480_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4481=true
              exact rawFrame00Block4481_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4482=true
              exact rawFrame00Block4482_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4483=true
              exact rawFrame00Block4483_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4484=true
              exact rawFrame00Block4484_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4485=true
              exact rawFrame00Block4485_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4486=true
              exact rawFrame00Block4486_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4487=true
              exact rawFrame00Block4487_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4488=true
              exact rawFrame00Block4488_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4489=true
              exact rawFrame00Block4489_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4490=true
              exact rawFrame00Block4490_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4491=true
              exact rawFrame00Block4491_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4492=true
              exact rawFrame00Block4492_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4493=true
              exact rawFrame00Block4493_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4494=true
              exact rawFrame00Block4494_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4495=true
              exact rawFrame00Block4495_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4496=true
              exact rawFrame00Block4496_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4497=true
              exact rawFrame00Block4497_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4498=true
              exact rawFrame00Block4498_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4499=true
              exact rawFrame00Block4499_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4500=true
              exact rawFrame00Block4500_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4501=true
              exact rawFrame00Block4501_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4502=true
              exact rawFrame00Block4502_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4503=true
              exact rawFrame00Block4503_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4504=true
              exact rawFrame00Block4504_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4505=true
              exact rawFrame00Block4505_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4506=true
              exact rawFrame00Block4506_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4507=true
              exact rawFrame00Block4507_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4508=true
              exact rawFrame00Block4508_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4509=true
              exact rawFrame00Block4509_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4510=true
              exact rawFrame00Block4510_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4511=true
              exact rawFrame00Block4511_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00140Lookup b)=true
    rw [show rawPart00140Lookup b=#[] by simp only [rawPart00140Lookup,if_neg hc]]
    rfl

theorem RawPart00140_size (b : Nat) (hb : b<32) : (rawPart00140Lookup b).size=min 256 (1562275-256*(4480+b)) := by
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
              change rawFrame00Block4480.size=min 256 (1562275-256*(4480+0))
              have he : min 256 (1562275-256*(4480+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4480_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4481.size=min 256 (1562275-256*(4480+1))
              have he : min 256 (1562275-256*(4480+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4481_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4482.size=min 256 (1562275-256*(4480+2))
              have he : min 256 (1562275-256*(4480+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4482_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4483.size=min 256 (1562275-256*(4480+3))
              have he : min 256 (1562275-256*(4480+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4483_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4484.size=min 256 (1562275-256*(4480+4))
              have he : min 256 (1562275-256*(4480+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4484_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4485.size=min 256 (1562275-256*(4480+5))
              have he : min 256 (1562275-256*(4480+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4485_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4486.size=min 256 (1562275-256*(4480+6))
              have he : min 256 (1562275-256*(4480+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4486_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4487.size=min 256 (1562275-256*(4480+7))
              have he : min 256 (1562275-256*(4480+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4487_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4488.size=min 256 (1562275-256*(4480+8))
              have he : min 256 (1562275-256*(4480+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4488_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4489.size=min 256 (1562275-256*(4480+9))
              have he : min 256 (1562275-256*(4480+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4489_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4490.size=min 256 (1562275-256*(4480+10))
              have he : min 256 (1562275-256*(4480+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4490_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4491.size=min 256 (1562275-256*(4480+11))
              have he : min 256 (1562275-256*(4480+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4491_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4492.size=min 256 (1562275-256*(4480+12))
              have he : min 256 (1562275-256*(4480+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4492_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4493.size=min 256 (1562275-256*(4480+13))
              have he : min 256 (1562275-256*(4480+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4493_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4494.size=min 256 (1562275-256*(4480+14))
              have he : min 256 (1562275-256*(4480+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4494_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4495.size=min 256 (1562275-256*(4480+15))
              have he : min 256 (1562275-256*(4480+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4495_size_checked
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
              change rawFrame00Block4496.size=min 256 (1562275-256*(4480+16))
              have he : min 256 (1562275-256*(4480+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4496_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4497.size=min 256 (1562275-256*(4480+17))
              have he : min 256 (1562275-256*(4480+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4497_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4498.size=min 256 (1562275-256*(4480+18))
              have he : min 256 (1562275-256*(4480+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4498_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4499.size=min 256 (1562275-256*(4480+19))
              have he : min 256 (1562275-256*(4480+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4499_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4500.size=min 256 (1562275-256*(4480+20))
              have he : min 256 (1562275-256*(4480+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4500_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4501.size=min 256 (1562275-256*(4480+21))
              have he : min 256 (1562275-256*(4480+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4501_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4502.size=min 256 (1562275-256*(4480+22))
              have he : min 256 (1562275-256*(4480+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4502_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4503.size=min 256 (1562275-256*(4480+23))
              have he : min 256 (1562275-256*(4480+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4503_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4504.size=min 256 (1562275-256*(4480+24))
              have he : min 256 (1562275-256*(4480+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4504_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4505.size=min 256 (1562275-256*(4480+25))
              have he : min 256 (1562275-256*(4480+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4505_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4506.size=min 256 (1562275-256*(4480+26))
              have he : min 256 (1562275-256*(4480+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4506_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4507.size=min 256 (1562275-256*(4480+27))
              have he : min 256 (1562275-256*(4480+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4507_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4508.size=min 256 (1562275-256*(4480+28))
              have he : min 256 (1562275-256*(4480+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4508_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4509.size=min 256 (1562275-256*(4480+29))
              have he : min 256 (1562275-256*(4480+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4509_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4510.size=min 256 (1562275-256*(4480+30))
              have he : min 256 (1562275-256*(4480+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4510_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4511.size=min 256 (1562275-256*(4480+31))
              have he : min 256 (1562275-256*(4480+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4511_size_checked
  ·
    have he : 1562275≤256*(4480+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00140Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00140_boundary (b : Nat) (hb : b<32) (hpos : 0<4480+b) (hactive : 256*(4480+b)<1562275) :
    ((if b=0 then rawPart00140Previous else rawPart00140Lookup (b-1))[255]!).singletonWord <
      ((rawPart00140Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4479[255]!).singletonWord<(rawFrame00Block4480[0]!).singletonWord
            have hs : rawFrame00Block4479.size=256 := beq_iff_eq.mp rawFrame00Block4479_size_checked
            have hh := of_decide_eq_true rawFrame00Block4480_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4480[255]!).singletonWord<(rawFrame00Block4481[0]!).singletonWord
            have hs : rawFrame00Block4480.size=256 := beq_iff_eq.mp rawFrame00Block4480_size_checked
            have hh := of_decide_eq_true rawFrame00Block4481_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4481[255]!).singletonWord<(rawFrame00Block4482[0]!).singletonWord
            have hs : rawFrame00Block4481.size=256 := beq_iff_eq.mp rawFrame00Block4481_size_checked
            have hh := of_decide_eq_true rawFrame00Block4482_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4482[255]!).singletonWord<(rawFrame00Block4483[0]!).singletonWord
            have hs : rawFrame00Block4482.size=256 := beq_iff_eq.mp rawFrame00Block4482_size_checked
            have hh := of_decide_eq_true rawFrame00Block4483_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4483[255]!).singletonWord<(rawFrame00Block4484[0]!).singletonWord
            have hs : rawFrame00Block4483.size=256 := beq_iff_eq.mp rawFrame00Block4483_size_checked
            have hh := of_decide_eq_true rawFrame00Block4484_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4484[255]!).singletonWord<(rawFrame00Block4485[0]!).singletonWord
            have hs : rawFrame00Block4484.size=256 := beq_iff_eq.mp rawFrame00Block4484_size_checked
            have hh := of_decide_eq_true rawFrame00Block4485_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4485[255]!).singletonWord<(rawFrame00Block4486[0]!).singletonWord
            have hs : rawFrame00Block4485.size=256 := beq_iff_eq.mp rawFrame00Block4485_size_checked
            have hh := of_decide_eq_true rawFrame00Block4486_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4486[255]!).singletonWord<(rawFrame00Block4487[0]!).singletonWord
            have hs : rawFrame00Block4486.size=256 := beq_iff_eq.mp rawFrame00Block4486_size_checked
            have hh := of_decide_eq_true rawFrame00Block4487_boundary_checked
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
            change (rawFrame00Block4487[255]!).singletonWord<(rawFrame00Block4488[0]!).singletonWord
            have hs : rawFrame00Block4487.size=256 := beq_iff_eq.mp rawFrame00Block4487_size_checked
            have hh := of_decide_eq_true rawFrame00Block4488_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4488[255]!).singletonWord<(rawFrame00Block4489[0]!).singletonWord
            have hs : rawFrame00Block4488.size=256 := beq_iff_eq.mp rawFrame00Block4488_size_checked
            have hh := of_decide_eq_true rawFrame00Block4489_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4489[255]!).singletonWord<(rawFrame00Block4490[0]!).singletonWord
            have hs : rawFrame00Block4489.size=256 := beq_iff_eq.mp rawFrame00Block4489_size_checked
            have hh := of_decide_eq_true rawFrame00Block4490_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4490[255]!).singletonWord<(rawFrame00Block4491[0]!).singletonWord
            have hs : rawFrame00Block4490.size=256 := beq_iff_eq.mp rawFrame00Block4490_size_checked
            have hh := of_decide_eq_true rawFrame00Block4491_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4491[255]!).singletonWord<(rawFrame00Block4492[0]!).singletonWord
            have hs : rawFrame00Block4491.size=256 := beq_iff_eq.mp rawFrame00Block4491_size_checked
            have hh := of_decide_eq_true rawFrame00Block4492_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4492[255]!).singletonWord<(rawFrame00Block4493[0]!).singletonWord
            have hs : rawFrame00Block4492.size=256 := beq_iff_eq.mp rawFrame00Block4492_size_checked
            have hh := of_decide_eq_true rawFrame00Block4493_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4493[255]!).singletonWord<(rawFrame00Block4494[0]!).singletonWord
            have hs : rawFrame00Block4493.size=256 := beq_iff_eq.mp rawFrame00Block4493_size_checked
            have hh := of_decide_eq_true rawFrame00Block4494_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4494[255]!).singletonWord<(rawFrame00Block4495[0]!).singletonWord
            have hs : rawFrame00Block4494.size=256 := beq_iff_eq.mp rawFrame00Block4494_size_checked
            have hh := of_decide_eq_true rawFrame00Block4495_boundary_checked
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
            change (rawFrame00Block4495[255]!).singletonWord<(rawFrame00Block4496[0]!).singletonWord
            have hs : rawFrame00Block4495.size=256 := beq_iff_eq.mp rawFrame00Block4495_size_checked
            have hh := of_decide_eq_true rawFrame00Block4496_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4496[255]!).singletonWord<(rawFrame00Block4497[0]!).singletonWord
            have hs : rawFrame00Block4496.size=256 := beq_iff_eq.mp rawFrame00Block4496_size_checked
            have hh := of_decide_eq_true rawFrame00Block4497_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4497[255]!).singletonWord<(rawFrame00Block4498[0]!).singletonWord
            have hs : rawFrame00Block4497.size=256 := beq_iff_eq.mp rawFrame00Block4497_size_checked
            have hh := of_decide_eq_true rawFrame00Block4498_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4498[255]!).singletonWord<(rawFrame00Block4499[0]!).singletonWord
            have hs : rawFrame00Block4498.size=256 := beq_iff_eq.mp rawFrame00Block4498_size_checked
            have hh := of_decide_eq_true rawFrame00Block4499_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4499[255]!).singletonWord<(rawFrame00Block4500[0]!).singletonWord
            have hs : rawFrame00Block4499.size=256 := beq_iff_eq.mp rawFrame00Block4499_size_checked
            have hh := of_decide_eq_true rawFrame00Block4500_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4500[255]!).singletonWord<(rawFrame00Block4501[0]!).singletonWord
            have hs : rawFrame00Block4500.size=256 := beq_iff_eq.mp rawFrame00Block4500_size_checked
            have hh := of_decide_eq_true rawFrame00Block4501_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4501[255]!).singletonWord<(rawFrame00Block4502[0]!).singletonWord
            have hs : rawFrame00Block4501.size=256 := beq_iff_eq.mp rawFrame00Block4501_size_checked
            have hh := of_decide_eq_true rawFrame00Block4502_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4502[255]!).singletonWord<(rawFrame00Block4503[0]!).singletonWord
            have hs : rawFrame00Block4502.size=256 := beq_iff_eq.mp rawFrame00Block4502_size_checked
            have hh := of_decide_eq_true rawFrame00Block4503_boundary_checked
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
            change (rawFrame00Block4503[255]!).singletonWord<(rawFrame00Block4504[0]!).singletonWord
            have hs : rawFrame00Block4503.size=256 := beq_iff_eq.mp rawFrame00Block4503_size_checked
            have hh := of_decide_eq_true rawFrame00Block4504_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4504[255]!).singletonWord<(rawFrame00Block4505[0]!).singletonWord
            have hs : rawFrame00Block4504.size=256 := beq_iff_eq.mp rawFrame00Block4504_size_checked
            have hh := of_decide_eq_true rawFrame00Block4505_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4505[255]!).singletonWord<(rawFrame00Block4506[0]!).singletonWord
            have hs : rawFrame00Block4505.size=256 := beq_iff_eq.mp rawFrame00Block4505_size_checked
            have hh := of_decide_eq_true rawFrame00Block4506_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4506[255]!).singletonWord<(rawFrame00Block4507[0]!).singletonWord
            have hs : rawFrame00Block4506.size=256 := beq_iff_eq.mp rawFrame00Block4506_size_checked
            have hh := of_decide_eq_true rawFrame00Block4507_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4507[255]!).singletonWord<(rawFrame00Block4508[0]!).singletonWord
            have hs : rawFrame00Block4507.size=256 := beq_iff_eq.mp rawFrame00Block4507_size_checked
            have hh := of_decide_eq_true rawFrame00Block4508_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4508[255]!).singletonWord<(rawFrame00Block4509[0]!).singletonWord
            have hs : rawFrame00Block4508.size=256 := beq_iff_eq.mp rawFrame00Block4508_size_checked
            have hh := of_decide_eq_true rawFrame00Block4509_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4509[255]!).singletonWord<(rawFrame00Block4510[0]!).singletonWord
            have hs : rawFrame00Block4509.size=256 := beq_iff_eq.mp rawFrame00Block4509_size_checked
            have hh := of_decide_eq_true rawFrame00Block4510_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4510[255]!).singletonWord<(rawFrame00Block4511[0]!).singletonWord
            have hs : rawFrame00Block4510.size=256 := beq_iff_eq.mp rawFrame00Block4510_size_checked
            have hh := of_decide_eq_true rawFrame00Block4511_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00140_checked
#print axioms RawPart00140_size
#print axioms RawPart00140_boundary

end TanukiP62.RawSyndromeCover.CertificateData
