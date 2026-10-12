import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00109Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part109Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part108Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00109_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00109Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3488=true
              exact rawFrame00Block3488_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3489=true
              exact rawFrame00Block3489_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3490=true
              exact rawFrame00Block3490_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3491=true
              exact rawFrame00Block3491_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3492=true
              exact rawFrame00Block3492_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3493=true
              exact rawFrame00Block3493_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3494=true
              exact rawFrame00Block3494_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3495=true
              exact rawFrame00Block3495_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3496=true
              exact rawFrame00Block3496_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3497=true
              exact rawFrame00Block3497_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3498=true
              exact rawFrame00Block3498_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3499=true
              exact rawFrame00Block3499_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3500=true
              exact rawFrame00Block3500_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3501=true
              exact rawFrame00Block3501_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3502=true
              exact rawFrame00Block3502_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3503=true
              exact rawFrame00Block3503_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3504=true
              exact rawFrame00Block3504_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3505=true
              exact rawFrame00Block3505_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3506=true
              exact rawFrame00Block3506_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3507=true
              exact rawFrame00Block3507_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3508=true
              exact rawFrame00Block3508_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3509=true
              exact rawFrame00Block3509_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3510=true
              exact rawFrame00Block3510_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3511=true
              exact rawFrame00Block3511_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3512=true
              exact rawFrame00Block3512_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3513=true
              exact rawFrame00Block3513_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3514=true
              exact rawFrame00Block3514_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3515=true
              exact rawFrame00Block3515_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3516=true
              exact rawFrame00Block3516_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3517=true
              exact rawFrame00Block3517_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3518=true
              exact rawFrame00Block3518_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3519=true
              exact rawFrame00Block3519_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00109Lookup b)=true
    rw [show rawPart00109Lookup b=#[] by simp only [rawPart00109Lookup,if_neg hc]]
    rfl

theorem RawPart00109_size (b : Nat) (hb : b<32) : (rawPart00109Lookup b).size=min 256 (1562275-256*(3488+b)) := by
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
              change rawFrame00Block3488.size=min 256 (1562275-256*(3488+0))
              have he : min 256 (1562275-256*(3488+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3488_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3489.size=min 256 (1562275-256*(3488+1))
              have he : min 256 (1562275-256*(3488+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3489_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3490.size=min 256 (1562275-256*(3488+2))
              have he : min 256 (1562275-256*(3488+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3490_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3491.size=min 256 (1562275-256*(3488+3))
              have he : min 256 (1562275-256*(3488+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3491_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3492.size=min 256 (1562275-256*(3488+4))
              have he : min 256 (1562275-256*(3488+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3492_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3493.size=min 256 (1562275-256*(3488+5))
              have he : min 256 (1562275-256*(3488+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3493_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3494.size=min 256 (1562275-256*(3488+6))
              have he : min 256 (1562275-256*(3488+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3494_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3495.size=min 256 (1562275-256*(3488+7))
              have he : min 256 (1562275-256*(3488+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3495_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3496.size=min 256 (1562275-256*(3488+8))
              have he : min 256 (1562275-256*(3488+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3496_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3497.size=min 256 (1562275-256*(3488+9))
              have he : min 256 (1562275-256*(3488+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3497_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3498.size=min 256 (1562275-256*(3488+10))
              have he : min 256 (1562275-256*(3488+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3498_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3499.size=min 256 (1562275-256*(3488+11))
              have he : min 256 (1562275-256*(3488+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3499_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3500.size=min 256 (1562275-256*(3488+12))
              have he : min 256 (1562275-256*(3488+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3500_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3501.size=min 256 (1562275-256*(3488+13))
              have he : min 256 (1562275-256*(3488+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3501_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3502.size=min 256 (1562275-256*(3488+14))
              have he : min 256 (1562275-256*(3488+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3502_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3503.size=min 256 (1562275-256*(3488+15))
              have he : min 256 (1562275-256*(3488+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3503_size_checked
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
              change rawFrame00Block3504.size=min 256 (1562275-256*(3488+16))
              have he : min 256 (1562275-256*(3488+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3504_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3505.size=min 256 (1562275-256*(3488+17))
              have he : min 256 (1562275-256*(3488+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3505_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3506.size=min 256 (1562275-256*(3488+18))
              have he : min 256 (1562275-256*(3488+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3506_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3507.size=min 256 (1562275-256*(3488+19))
              have he : min 256 (1562275-256*(3488+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3507_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3508.size=min 256 (1562275-256*(3488+20))
              have he : min 256 (1562275-256*(3488+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3508_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3509.size=min 256 (1562275-256*(3488+21))
              have he : min 256 (1562275-256*(3488+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3509_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3510.size=min 256 (1562275-256*(3488+22))
              have he : min 256 (1562275-256*(3488+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3510_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3511.size=min 256 (1562275-256*(3488+23))
              have he : min 256 (1562275-256*(3488+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3511_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3512.size=min 256 (1562275-256*(3488+24))
              have he : min 256 (1562275-256*(3488+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3512_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3513.size=min 256 (1562275-256*(3488+25))
              have he : min 256 (1562275-256*(3488+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3513_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3514.size=min 256 (1562275-256*(3488+26))
              have he : min 256 (1562275-256*(3488+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3514_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3515.size=min 256 (1562275-256*(3488+27))
              have he : min 256 (1562275-256*(3488+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3515_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3516.size=min 256 (1562275-256*(3488+28))
              have he : min 256 (1562275-256*(3488+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3516_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3517.size=min 256 (1562275-256*(3488+29))
              have he : min 256 (1562275-256*(3488+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3517_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3518.size=min 256 (1562275-256*(3488+30))
              have he : min 256 (1562275-256*(3488+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3518_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3519.size=min 256 (1562275-256*(3488+31))
              have he : min 256 (1562275-256*(3488+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3519_size_checked
  ·
    have he : 1562275≤256*(3488+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00109Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00109_boundary (b : Nat) (hb : b<32) (hpos : 0<3488+b) (hactive : 256*(3488+b)<1562275) :
    ((if b=0 then rawPart00109Previous else rawPart00109Lookup (b-1))[255]!).singletonWord <
      ((rawPart00109Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3487[255]!).singletonWord<(rawFrame00Block3488[0]!).singletonWord
            have hs : rawFrame00Block3487.size=256 := beq_iff_eq.mp rawFrame00Block3487_size_checked
            have hh := of_decide_eq_true rawFrame00Block3488_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3488[255]!).singletonWord<(rawFrame00Block3489[0]!).singletonWord
            have hs : rawFrame00Block3488.size=256 := beq_iff_eq.mp rawFrame00Block3488_size_checked
            have hh := of_decide_eq_true rawFrame00Block3489_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3489[255]!).singletonWord<(rawFrame00Block3490[0]!).singletonWord
            have hs : rawFrame00Block3489.size=256 := beq_iff_eq.mp rawFrame00Block3489_size_checked
            have hh := of_decide_eq_true rawFrame00Block3490_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3490[255]!).singletonWord<(rawFrame00Block3491[0]!).singletonWord
            have hs : rawFrame00Block3490.size=256 := beq_iff_eq.mp rawFrame00Block3490_size_checked
            have hh := of_decide_eq_true rawFrame00Block3491_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3491[255]!).singletonWord<(rawFrame00Block3492[0]!).singletonWord
            have hs : rawFrame00Block3491.size=256 := beq_iff_eq.mp rawFrame00Block3491_size_checked
            have hh := of_decide_eq_true rawFrame00Block3492_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3492[255]!).singletonWord<(rawFrame00Block3493[0]!).singletonWord
            have hs : rawFrame00Block3492.size=256 := beq_iff_eq.mp rawFrame00Block3492_size_checked
            have hh := of_decide_eq_true rawFrame00Block3493_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3493[255]!).singletonWord<(rawFrame00Block3494[0]!).singletonWord
            have hs : rawFrame00Block3493.size=256 := beq_iff_eq.mp rawFrame00Block3493_size_checked
            have hh := of_decide_eq_true rawFrame00Block3494_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3494[255]!).singletonWord<(rawFrame00Block3495[0]!).singletonWord
            have hs : rawFrame00Block3494.size=256 := beq_iff_eq.mp rawFrame00Block3494_size_checked
            have hh := of_decide_eq_true rawFrame00Block3495_boundary_checked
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
            change (rawFrame00Block3495[255]!).singletonWord<(rawFrame00Block3496[0]!).singletonWord
            have hs : rawFrame00Block3495.size=256 := beq_iff_eq.mp rawFrame00Block3495_size_checked
            have hh := of_decide_eq_true rawFrame00Block3496_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3496[255]!).singletonWord<(rawFrame00Block3497[0]!).singletonWord
            have hs : rawFrame00Block3496.size=256 := beq_iff_eq.mp rawFrame00Block3496_size_checked
            have hh := of_decide_eq_true rawFrame00Block3497_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3497[255]!).singletonWord<(rawFrame00Block3498[0]!).singletonWord
            have hs : rawFrame00Block3497.size=256 := beq_iff_eq.mp rawFrame00Block3497_size_checked
            have hh := of_decide_eq_true rawFrame00Block3498_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3498[255]!).singletonWord<(rawFrame00Block3499[0]!).singletonWord
            have hs : rawFrame00Block3498.size=256 := beq_iff_eq.mp rawFrame00Block3498_size_checked
            have hh := of_decide_eq_true rawFrame00Block3499_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3499[255]!).singletonWord<(rawFrame00Block3500[0]!).singletonWord
            have hs : rawFrame00Block3499.size=256 := beq_iff_eq.mp rawFrame00Block3499_size_checked
            have hh := of_decide_eq_true rawFrame00Block3500_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3500[255]!).singletonWord<(rawFrame00Block3501[0]!).singletonWord
            have hs : rawFrame00Block3500.size=256 := beq_iff_eq.mp rawFrame00Block3500_size_checked
            have hh := of_decide_eq_true rawFrame00Block3501_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3501[255]!).singletonWord<(rawFrame00Block3502[0]!).singletonWord
            have hs : rawFrame00Block3501.size=256 := beq_iff_eq.mp rawFrame00Block3501_size_checked
            have hh := of_decide_eq_true rawFrame00Block3502_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3502[255]!).singletonWord<(rawFrame00Block3503[0]!).singletonWord
            have hs : rawFrame00Block3502.size=256 := beq_iff_eq.mp rawFrame00Block3502_size_checked
            have hh := of_decide_eq_true rawFrame00Block3503_boundary_checked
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
            change (rawFrame00Block3503[255]!).singletonWord<(rawFrame00Block3504[0]!).singletonWord
            have hs : rawFrame00Block3503.size=256 := beq_iff_eq.mp rawFrame00Block3503_size_checked
            have hh := of_decide_eq_true rawFrame00Block3504_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3504[255]!).singletonWord<(rawFrame00Block3505[0]!).singletonWord
            have hs : rawFrame00Block3504.size=256 := beq_iff_eq.mp rawFrame00Block3504_size_checked
            have hh := of_decide_eq_true rawFrame00Block3505_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3505[255]!).singletonWord<(rawFrame00Block3506[0]!).singletonWord
            have hs : rawFrame00Block3505.size=256 := beq_iff_eq.mp rawFrame00Block3505_size_checked
            have hh := of_decide_eq_true rawFrame00Block3506_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3506[255]!).singletonWord<(rawFrame00Block3507[0]!).singletonWord
            have hs : rawFrame00Block3506.size=256 := beq_iff_eq.mp rawFrame00Block3506_size_checked
            have hh := of_decide_eq_true rawFrame00Block3507_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3507[255]!).singletonWord<(rawFrame00Block3508[0]!).singletonWord
            have hs : rawFrame00Block3507.size=256 := beq_iff_eq.mp rawFrame00Block3507_size_checked
            have hh := of_decide_eq_true rawFrame00Block3508_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3508[255]!).singletonWord<(rawFrame00Block3509[0]!).singletonWord
            have hs : rawFrame00Block3508.size=256 := beq_iff_eq.mp rawFrame00Block3508_size_checked
            have hh := of_decide_eq_true rawFrame00Block3509_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3509[255]!).singletonWord<(rawFrame00Block3510[0]!).singletonWord
            have hs : rawFrame00Block3509.size=256 := beq_iff_eq.mp rawFrame00Block3509_size_checked
            have hh := of_decide_eq_true rawFrame00Block3510_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3510[255]!).singletonWord<(rawFrame00Block3511[0]!).singletonWord
            have hs : rawFrame00Block3510.size=256 := beq_iff_eq.mp rawFrame00Block3510_size_checked
            have hh := of_decide_eq_true rawFrame00Block3511_boundary_checked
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
            change (rawFrame00Block3511[255]!).singletonWord<(rawFrame00Block3512[0]!).singletonWord
            have hs : rawFrame00Block3511.size=256 := beq_iff_eq.mp rawFrame00Block3511_size_checked
            have hh := of_decide_eq_true rawFrame00Block3512_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3512[255]!).singletonWord<(rawFrame00Block3513[0]!).singletonWord
            have hs : rawFrame00Block3512.size=256 := beq_iff_eq.mp rawFrame00Block3512_size_checked
            have hh := of_decide_eq_true rawFrame00Block3513_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3513[255]!).singletonWord<(rawFrame00Block3514[0]!).singletonWord
            have hs : rawFrame00Block3513.size=256 := beq_iff_eq.mp rawFrame00Block3513_size_checked
            have hh := of_decide_eq_true rawFrame00Block3514_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3514[255]!).singletonWord<(rawFrame00Block3515[0]!).singletonWord
            have hs : rawFrame00Block3514.size=256 := beq_iff_eq.mp rawFrame00Block3514_size_checked
            have hh := of_decide_eq_true rawFrame00Block3515_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3515[255]!).singletonWord<(rawFrame00Block3516[0]!).singletonWord
            have hs : rawFrame00Block3515.size=256 := beq_iff_eq.mp rawFrame00Block3515_size_checked
            have hh := of_decide_eq_true rawFrame00Block3516_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3516[255]!).singletonWord<(rawFrame00Block3517[0]!).singletonWord
            have hs : rawFrame00Block3516.size=256 := beq_iff_eq.mp rawFrame00Block3516_size_checked
            have hh := of_decide_eq_true rawFrame00Block3517_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3517[255]!).singletonWord<(rawFrame00Block3518[0]!).singletonWord
            have hs : rawFrame00Block3517.size=256 := beq_iff_eq.mp rawFrame00Block3517_size_checked
            have hh := of_decide_eq_true rawFrame00Block3518_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3518[255]!).singletonWord<(rawFrame00Block3519[0]!).singletonWord
            have hs : rawFrame00Block3518.size=256 := beq_iff_eq.mp rawFrame00Block3518_size_checked
            have hh := of_decide_eq_true rawFrame00Block3519_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00109_checked
#print axioms RawPart00109_size
#print axioms RawPart00109_boundary

end TanukiP62.RawSyndromeCover.CertificateData
