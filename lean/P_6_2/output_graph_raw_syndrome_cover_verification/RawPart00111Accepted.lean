import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00111Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part111Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part110Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00111_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00111Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3552=true
              exact rawFrame00Block3552_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3553=true
              exact rawFrame00Block3553_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3554=true
              exact rawFrame00Block3554_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3555=true
              exact rawFrame00Block3555_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3556=true
              exact rawFrame00Block3556_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3557=true
              exact rawFrame00Block3557_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3558=true
              exact rawFrame00Block3558_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3559=true
              exact rawFrame00Block3559_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3560=true
              exact rawFrame00Block3560_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3561=true
              exact rawFrame00Block3561_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3562=true
              exact rawFrame00Block3562_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3563=true
              exact rawFrame00Block3563_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3564=true
              exact rawFrame00Block3564_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3565=true
              exact rawFrame00Block3565_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3566=true
              exact rawFrame00Block3566_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3567=true
              exact rawFrame00Block3567_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3568=true
              exact rawFrame00Block3568_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3569=true
              exact rawFrame00Block3569_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3570=true
              exact rawFrame00Block3570_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3571=true
              exact rawFrame00Block3571_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3572=true
              exact rawFrame00Block3572_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3573=true
              exact rawFrame00Block3573_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3574=true
              exact rawFrame00Block3574_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3575=true
              exact rawFrame00Block3575_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3576=true
              exact rawFrame00Block3576_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3577=true
              exact rawFrame00Block3577_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3578=true
              exact rawFrame00Block3578_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3579=true
              exact rawFrame00Block3579_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3580=true
              exact rawFrame00Block3580_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3581=true
              exact rawFrame00Block3581_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3582=true
              exact rawFrame00Block3582_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3583=true
              exact rawFrame00Block3583_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00111Lookup b)=true
    rw [show rawPart00111Lookup b=#[] by simp only [rawPart00111Lookup,if_neg hc]]
    rfl

theorem RawPart00111_size (b : Nat) (hb : b<32) : (rawPart00111Lookup b).size=min 256 (1562275-256*(3552+b)) := by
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
              change rawFrame00Block3552.size=min 256 (1562275-256*(3552+0))
              have he : min 256 (1562275-256*(3552+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3552_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3553.size=min 256 (1562275-256*(3552+1))
              have he : min 256 (1562275-256*(3552+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3553_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3554.size=min 256 (1562275-256*(3552+2))
              have he : min 256 (1562275-256*(3552+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3554_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3555.size=min 256 (1562275-256*(3552+3))
              have he : min 256 (1562275-256*(3552+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3555_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3556.size=min 256 (1562275-256*(3552+4))
              have he : min 256 (1562275-256*(3552+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3556_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3557.size=min 256 (1562275-256*(3552+5))
              have he : min 256 (1562275-256*(3552+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3557_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3558.size=min 256 (1562275-256*(3552+6))
              have he : min 256 (1562275-256*(3552+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3558_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3559.size=min 256 (1562275-256*(3552+7))
              have he : min 256 (1562275-256*(3552+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3559_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3560.size=min 256 (1562275-256*(3552+8))
              have he : min 256 (1562275-256*(3552+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3560_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3561.size=min 256 (1562275-256*(3552+9))
              have he : min 256 (1562275-256*(3552+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3561_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3562.size=min 256 (1562275-256*(3552+10))
              have he : min 256 (1562275-256*(3552+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3562_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3563.size=min 256 (1562275-256*(3552+11))
              have he : min 256 (1562275-256*(3552+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3563_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3564.size=min 256 (1562275-256*(3552+12))
              have he : min 256 (1562275-256*(3552+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3564_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3565.size=min 256 (1562275-256*(3552+13))
              have he : min 256 (1562275-256*(3552+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3565_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3566.size=min 256 (1562275-256*(3552+14))
              have he : min 256 (1562275-256*(3552+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3566_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3567.size=min 256 (1562275-256*(3552+15))
              have he : min 256 (1562275-256*(3552+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3567_size_checked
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
              change rawFrame00Block3568.size=min 256 (1562275-256*(3552+16))
              have he : min 256 (1562275-256*(3552+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3568_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3569.size=min 256 (1562275-256*(3552+17))
              have he : min 256 (1562275-256*(3552+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3569_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3570.size=min 256 (1562275-256*(3552+18))
              have he : min 256 (1562275-256*(3552+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3570_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3571.size=min 256 (1562275-256*(3552+19))
              have he : min 256 (1562275-256*(3552+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3571_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3572.size=min 256 (1562275-256*(3552+20))
              have he : min 256 (1562275-256*(3552+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3572_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3573.size=min 256 (1562275-256*(3552+21))
              have he : min 256 (1562275-256*(3552+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3573_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3574.size=min 256 (1562275-256*(3552+22))
              have he : min 256 (1562275-256*(3552+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3574_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3575.size=min 256 (1562275-256*(3552+23))
              have he : min 256 (1562275-256*(3552+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3575_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3576.size=min 256 (1562275-256*(3552+24))
              have he : min 256 (1562275-256*(3552+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3576_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3577.size=min 256 (1562275-256*(3552+25))
              have he : min 256 (1562275-256*(3552+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3577_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3578.size=min 256 (1562275-256*(3552+26))
              have he : min 256 (1562275-256*(3552+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3578_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3579.size=min 256 (1562275-256*(3552+27))
              have he : min 256 (1562275-256*(3552+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3579_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3580.size=min 256 (1562275-256*(3552+28))
              have he : min 256 (1562275-256*(3552+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3580_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3581.size=min 256 (1562275-256*(3552+29))
              have he : min 256 (1562275-256*(3552+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3581_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3582.size=min 256 (1562275-256*(3552+30))
              have he : min 256 (1562275-256*(3552+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3582_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3583.size=min 256 (1562275-256*(3552+31))
              have he : min 256 (1562275-256*(3552+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3583_size_checked
  ·
    have he : 1562275≤256*(3552+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00111Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00111_boundary (b : Nat) (hb : b<32) (hpos : 0<3552+b) (hactive : 256*(3552+b)<1562275) :
    ((if b=0 then rawPart00111Previous else rawPart00111Lookup (b-1))[255]!).singletonWord <
      ((rawPart00111Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3551[255]!).singletonWord<(rawFrame00Block3552[0]!).singletonWord
            have hs : rawFrame00Block3551.size=256 := beq_iff_eq.mp rawFrame00Block3551_size_checked
            have hh := of_decide_eq_true rawFrame00Block3552_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3552[255]!).singletonWord<(rawFrame00Block3553[0]!).singletonWord
            have hs : rawFrame00Block3552.size=256 := beq_iff_eq.mp rawFrame00Block3552_size_checked
            have hh := of_decide_eq_true rawFrame00Block3553_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3553[255]!).singletonWord<(rawFrame00Block3554[0]!).singletonWord
            have hs : rawFrame00Block3553.size=256 := beq_iff_eq.mp rawFrame00Block3553_size_checked
            have hh := of_decide_eq_true rawFrame00Block3554_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3554[255]!).singletonWord<(rawFrame00Block3555[0]!).singletonWord
            have hs : rawFrame00Block3554.size=256 := beq_iff_eq.mp rawFrame00Block3554_size_checked
            have hh := of_decide_eq_true rawFrame00Block3555_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3555[255]!).singletonWord<(rawFrame00Block3556[0]!).singletonWord
            have hs : rawFrame00Block3555.size=256 := beq_iff_eq.mp rawFrame00Block3555_size_checked
            have hh := of_decide_eq_true rawFrame00Block3556_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3556[255]!).singletonWord<(rawFrame00Block3557[0]!).singletonWord
            have hs : rawFrame00Block3556.size=256 := beq_iff_eq.mp rawFrame00Block3556_size_checked
            have hh := of_decide_eq_true rawFrame00Block3557_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3557[255]!).singletonWord<(rawFrame00Block3558[0]!).singletonWord
            have hs : rawFrame00Block3557.size=256 := beq_iff_eq.mp rawFrame00Block3557_size_checked
            have hh := of_decide_eq_true rawFrame00Block3558_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3558[255]!).singletonWord<(rawFrame00Block3559[0]!).singletonWord
            have hs : rawFrame00Block3558.size=256 := beq_iff_eq.mp rawFrame00Block3558_size_checked
            have hh := of_decide_eq_true rawFrame00Block3559_boundary_checked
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
            change (rawFrame00Block3559[255]!).singletonWord<(rawFrame00Block3560[0]!).singletonWord
            have hs : rawFrame00Block3559.size=256 := beq_iff_eq.mp rawFrame00Block3559_size_checked
            have hh := of_decide_eq_true rawFrame00Block3560_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3560[255]!).singletonWord<(rawFrame00Block3561[0]!).singletonWord
            have hs : rawFrame00Block3560.size=256 := beq_iff_eq.mp rawFrame00Block3560_size_checked
            have hh := of_decide_eq_true rawFrame00Block3561_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3561[255]!).singletonWord<(rawFrame00Block3562[0]!).singletonWord
            have hs : rawFrame00Block3561.size=256 := beq_iff_eq.mp rawFrame00Block3561_size_checked
            have hh := of_decide_eq_true rawFrame00Block3562_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3562[255]!).singletonWord<(rawFrame00Block3563[0]!).singletonWord
            have hs : rawFrame00Block3562.size=256 := beq_iff_eq.mp rawFrame00Block3562_size_checked
            have hh := of_decide_eq_true rawFrame00Block3563_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3563[255]!).singletonWord<(rawFrame00Block3564[0]!).singletonWord
            have hs : rawFrame00Block3563.size=256 := beq_iff_eq.mp rawFrame00Block3563_size_checked
            have hh := of_decide_eq_true rawFrame00Block3564_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3564[255]!).singletonWord<(rawFrame00Block3565[0]!).singletonWord
            have hs : rawFrame00Block3564.size=256 := beq_iff_eq.mp rawFrame00Block3564_size_checked
            have hh := of_decide_eq_true rawFrame00Block3565_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3565[255]!).singletonWord<(rawFrame00Block3566[0]!).singletonWord
            have hs : rawFrame00Block3565.size=256 := beq_iff_eq.mp rawFrame00Block3565_size_checked
            have hh := of_decide_eq_true rawFrame00Block3566_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3566[255]!).singletonWord<(rawFrame00Block3567[0]!).singletonWord
            have hs : rawFrame00Block3566.size=256 := beq_iff_eq.mp rawFrame00Block3566_size_checked
            have hh := of_decide_eq_true rawFrame00Block3567_boundary_checked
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
            change (rawFrame00Block3567[255]!).singletonWord<(rawFrame00Block3568[0]!).singletonWord
            have hs : rawFrame00Block3567.size=256 := beq_iff_eq.mp rawFrame00Block3567_size_checked
            have hh := of_decide_eq_true rawFrame00Block3568_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3568[255]!).singletonWord<(rawFrame00Block3569[0]!).singletonWord
            have hs : rawFrame00Block3568.size=256 := beq_iff_eq.mp rawFrame00Block3568_size_checked
            have hh := of_decide_eq_true rawFrame00Block3569_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3569[255]!).singletonWord<(rawFrame00Block3570[0]!).singletonWord
            have hs : rawFrame00Block3569.size=256 := beq_iff_eq.mp rawFrame00Block3569_size_checked
            have hh := of_decide_eq_true rawFrame00Block3570_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3570[255]!).singletonWord<(rawFrame00Block3571[0]!).singletonWord
            have hs : rawFrame00Block3570.size=256 := beq_iff_eq.mp rawFrame00Block3570_size_checked
            have hh := of_decide_eq_true rawFrame00Block3571_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3571[255]!).singletonWord<(rawFrame00Block3572[0]!).singletonWord
            have hs : rawFrame00Block3571.size=256 := beq_iff_eq.mp rawFrame00Block3571_size_checked
            have hh := of_decide_eq_true rawFrame00Block3572_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3572[255]!).singletonWord<(rawFrame00Block3573[0]!).singletonWord
            have hs : rawFrame00Block3572.size=256 := beq_iff_eq.mp rawFrame00Block3572_size_checked
            have hh := of_decide_eq_true rawFrame00Block3573_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3573[255]!).singletonWord<(rawFrame00Block3574[0]!).singletonWord
            have hs : rawFrame00Block3573.size=256 := beq_iff_eq.mp rawFrame00Block3573_size_checked
            have hh := of_decide_eq_true rawFrame00Block3574_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3574[255]!).singletonWord<(rawFrame00Block3575[0]!).singletonWord
            have hs : rawFrame00Block3574.size=256 := beq_iff_eq.mp rawFrame00Block3574_size_checked
            have hh := of_decide_eq_true rawFrame00Block3575_boundary_checked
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
            change (rawFrame00Block3575[255]!).singletonWord<(rawFrame00Block3576[0]!).singletonWord
            have hs : rawFrame00Block3575.size=256 := beq_iff_eq.mp rawFrame00Block3575_size_checked
            have hh := of_decide_eq_true rawFrame00Block3576_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3576[255]!).singletonWord<(rawFrame00Block3577[0]!).singletonWord
            have hs : rawFrame00Block3576.size=256 := beq_iff_eq.mp rawFrame00Block3576_size_checked
            have hh := of_decide_eq_true rawFrame00Block3577_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3577[255]!).singletonWord<(rawFrame00Block3578[0]!).singletonWord
            have hs : rawFrame00Block3577.size=256 := beq_iff_eq.mp rawFrame00Block3577_size_checked
            have hh := of_decide_eq_true rawFrame00Block3578_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3578[255]!).singletonWord<(rawFrame00Block3579[0]!).singletonWord
            have hs : rawFrame00Block3578.size=256 := beq_iff_eq.mp rawFrame00Block3578_size_checked
            have hh := of_decide_eq_true rawFrame00Block3579_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3579[255]!).singletonWord<(rawFrame00Block3580[0]!).singletonWord
            have hs : rawFrame00Block3579.size=256 := beq_iff_eq.mp rawFrame00Block3579_size_checked
            have hh := of_decide_eq_true rawFrame00Block3580_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3580[255]!).singletonWord<(rawFrame00Block3581[0]!).singletonWord
            have hs : rawFrame00Block3580.size=256 := beq_iff_eq.mp rawFrame00Block3580_size_checked
            have hh := of_decide_eq_true rawFrame00Block3581_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3581[255]!).singletonWord<(rawFrame00Block3582[0]!).singletonWord
            have hs : rawFrame00Block3581.size=256 := beq_iff_eq.mp rawFrame00Block3581_size_checked
            have hh := of_decide_eq_true rawFrame00Block3582_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3582[255]!).singletonWord<(rawFrame00Block3583[0]!).singletonWord
            have hs : rawFrame00Block3582.size=256 := beq_iff_eq.mp rawFrame00Block3582_size_checked
            have hh := of_decide_eq_true rawFrame00Block3583_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00111_checked
#print axioms RawPart00111_size
#print axioms RawPart00111_boundary

end TanukiP62.RawSyndromeCover.CertificateData
