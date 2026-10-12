import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00114Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part114Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part113Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00114_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00114Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3648=true
              exact rawFrame00Block3648_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3649=true
              exact rawFrame00Block3649_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3650=true
              exact rawFrame00Block3650_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3651=true
              exact rawFrame00Block3651_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3652=true
              exact rawFrame00Block3652_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3653=true
              exact rawFrame00Block3653_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3654=true
              exact rawFrame00Block3654_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3655=true
              exact rawFrame00Block3655_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3656=true
              exact rawFrame00Block3656_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3657=true
              exact rawFrame00Block3657_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3658=true
              exact rawFrame00Block3658_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3659=true
              exact rawFrame00Block3659_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3660=true
              exact rawFrame00Block3660_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3661=true
              exact rawFrame00Block3661_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3662=true
              exact rawFrame00Block3662_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3663=true
              exact rawFrame00Block3663_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3664=true
              exact rawFrame00Block3664_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3665=true
              exact rawFrame00Block3665_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3666=true
              exact rawFrame00Block3666_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3667=true
              exact rawFrame00Block3667_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3668=true
              exact rawFrame00Block3668_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3669=true
              exact rawFrame00Block3669_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3670=true
              exact rawFrame00Block3670_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3671=true
              exact rawFrame00Block3671_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3672=true
              exact rawFrame00Block3672_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3673=true
              exact rawFrame00Block3673_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3674=true
              exact rawFrame00Block3674_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3675=true
              exact rawFrame00Block3675_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3676=true
              exact rawFrame00Block3676_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3677=true
              exact rawFrame00Block3677_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3678=true
              exact rawFrame00Block3678_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3679=true
              exact rawFrame00Block3679_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00114Lookup b)=true
    rw [show rawPart00114Lookup b=#[] by simp only [rawPart00114Lookup,if_neg hc]]
    rfl

theorem RawPart00114_size (b : Nat) (hb : b<32) : (rawPart00114Lookup b).size=min 256 (1562275-256*(3648+b)) := by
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
              change rawFrame00Block3648.size=min 256 (1562275-256*(3648+0))
              have he : min 256 (1562275-256*(3648+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3648_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3649.size=min 256 (1562275-256*(3648+1))
              have he : min 256 (1562275-256*(3648+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3649_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3650.size=min 256 (1562275-256*(3648+2))
              have he : min 256 (1562275-256*(3648+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3650_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3651.size=min 256 (1562275-256*(3648+3))
              have he : min 256 (1562275-256*(3648+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3651_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3652.size=min 256 (1562275-256*(3648+4))
              have he : min 256 (1562275-256*(3648+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3652_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3653.size=min 256 (1562275-256*(3648+5))
              have he : min 256 (1562275-256*(3648+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3653_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3654.size=min 256 (1562275-256*(3648+6))
              have he : min 256 (1562275-256*(3648+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3654_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3655.size=min 256 (1562275-256*(3648+7))
              have he : min 256 (1562275-256*(3648+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3655_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3656.size=min 256 (1562275-256*(3648+8))
              have he : min 256 (1562275-256*(3648+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3656_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3657.size=min 256 (1562275-256*(3648+9))
              have he : min 256 (1562275-256*(3648+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3657_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3658.size=min 256 (1562275-256*(3648+10))
              have he : min 256 (1562275-256*(3648+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3658_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3659.size=min 256 (1562275-256*(3648+11))
              have he : min 256 (1562275-256*(3648+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3659_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3660.size=min 256 (1562275-256*(3648+12))
              have he : min 256 (1562275-256*(3648+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3660_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3661.size=min 256 (1562275-256*(3648+13))
              have he : min 256 (1562275-256*(3648+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3661_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3662.size=min 256 (1562275-256*(3648+14))
              have he : min 256 (1562275-256*(3648+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3662_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3663.size=min 256 (1562275-256*(3648+15))
              have he : min 256 (1562275-256*(3648+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3663_size_checked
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
              change rawFrame00Block3664.size=min 256 (1562275-256*(3648+16))
              have he : min 256 (1562275-256*(3648+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3664_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3665.size=min 256 (1562275-256*(3648+17))
              have he : min 256 (1562275-256*(3648+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3665_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3666.size=min 256 (1562275-256*(3648+18))
              have he : min 256 (1562275-256*(3648+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3666_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3667.size=min 256 (1562275-256*(3648+19))
              have he : min 256 (1562275-256*(3648+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3667_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3668.size=min 256 (1562275-256*(3648+20))
              have he : min 256 (1562275-256*(3648+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3668_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3669.size=min 256 (1562275-256*(3648+21))
              have he : min 256 (1562275-256*(3648+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3669_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3670.size=min 256 (1562275-256*(3648+22))
              have he : min 256 (1562275-256*(3648+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3670_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3671.size=min 256 (1562275-256*(3648+23))
              have he : min 256 (1562275-256*(3648+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3671_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3672.size=min 256 (1562275-256*(3648+24))
              have he : min 256 (1562275-256*(3648+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3672_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3673.size=min 256 (1562275-256*(3648+25))
              have he : min 256 (1562275-256*(3648+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3673_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3674.size=min 256 (1562275-256*(3648+26))
              have he : min 256 (1562275-256*(3648+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3674_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3675.size=min 256 (1562275-256*(3648+27))
              have he : min 256 (1562275-256*(3648+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3675_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3676.size=min 256 (1562275-256*(3648+28))
              have he : min 256 (1562275-256*(3648+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3676_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3677.size=min 256 (1562275-256*(3648+29))
              have he : min 256 (1562275-256*(3648+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3677_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3678.size=min 256 (1562275-256*(3648+30))
              have he : min 256 (1562275-256*(3648+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3678_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3679.size=min 256 (1562275-256*(3648+31))
              have he : min 256 (1562275-256*(3648+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3679_size_checked
  ·
    have he : 1562275≤256*(3648+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00114Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00114_boundary (b : Nat) (hb : b<32) (hpos : 0<3648+b) (hactive : 256*(3648+b)<1562275) :
    ((if b=0 then rawPart00114Previous else rawPart00114Lookup (b-1))[255]!).singletonWord <
      ((rawPart00114Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3647[255]!).singletonWord<(rawFrame00Block3648[0]!).singletonWord
            have hs : rawFrame00Block3647.size=256 := beq_iff_eq.mp rawFrame00Block3647_size_checked
            have hh := of_decide_eq_true rawFrame00Block3648_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3648[255]!).singletonWord<(rawFrame00Block3649[0]!).singletonWord
            have hs : rawFrame00Block3648.size=256 := beq_iff_eq.mp rawFrame00Block3648_size_checked
            have hh := of_decide_eq_true rawFrame00Block3649_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3649[255]!).singletonWord<(rawFrame00Block3650[0]!).singletonWord
            have hs : rawFrame00Block3649.size=256 := beq_iff_eq.mp rawFrame00Block3649_size_checked
            have hh := of_decide_eq_true rawFrame00Block3650_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3650[255]!).singletonWord<(rawFrame00Block3651[0]!).singletonWord
            have hs : rawFrame00Block3650.size=256 := beq_iff_eq.mp rawFrame00Block3650_size_checked
            have hh := of_decide_eq_true rawFrame00Block3651_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3651[255]!).singletonWord<(rawFrame00Block3652[0]!).singletonWord
            have hs : rawFrame00Block3651.size=256 := beq_iff_eq.mp rawFrame00Block3651_size_checked
            have hh := of_decide_eq_true rawFrame00Block3652_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3652[255]!).singletonWord<(rawFrame00Block3653[0]!).singletonWord
            have hs : rawFrame00Block3652.size=256 := beq_iff_eq.mp rawFrame00Block3652_size_checked
            have hh := of_decide_eq_true rawFrame00Block3653_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3653[255]!).singletonWord<(rawFrame00Block3654[0]!).singletonWord
            have hs : rawFrame00Block3653.size=256 := beq_iff_eq.mp rawFrame00Block3653_size_checked
            have hh := of_decide_eq_true rawFrame00Block3654_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3654[255]!).singletonWord<(rawFrame00Block3655[0]!).singletonWord
            have hs : rawFrame00Block3654.size=256 := beq_iff_eq.mp rawFrame00Block3654_size_checked
            have hh := of_decide_eq_true rawFrame00Block3655_boundary_checked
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
            change (rawFrame00Block3655[255]!).singletonWord<(rawFrame00Block3656[0]!).singletonWord
            have hs : rawFrame00Block3655.size=256 := beq_iff_eq.mp rawFrame00Block3655_size_checked
            have hh := of_decide_eq_true rawFrame00Block3656_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3656[255]!).singletonWord<(rawFrame00Block3657[0]!).singletonWord
            have hs : rawFrame00Block3656.size=256 := beq_iff_eq.mp rawFrame00Block3656_size_checked
            have hh := of_decide_eq_true rawFrame00Block3657_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3657[255]!).singletonWord<(rawFrame00Block3658[0]!).singletonWord
            have hs : rawFrame00Block3657.size=256 := beq_iff_eq.mp rawFrame00Block3657_size_checked
            have hh := of_decide_eq_true rawFrame00Block3658_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3658[255]!).singletonWord<(rawFrame00Block3659[0]!).singletonWord
            have hs : rawFrame00Block3658.size=256 := beq_iff_eq.mp rawFrame00Block3658_size_checked
            have hh := of_decide_eq_true rawFrame00Block3659_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3659[255]!).singletonWord<(rawFrame00Block3660[0]!).singletonWord
            have hs : rawFrame00Block3659.size=256 := beq_iff_eq.mp rawFrame00Block3659_size_checked
            have hh := of_decide_eq_true rawFrame00Block3660_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3660[255]!).singletonWord<(rawFrame00Block3661[0]!).singletonWord
            have hs : rawFrame00Block3660.size=256 := beq_iff_eq.mp rawFrame00Block3660_size_checked
            have hh := of_decide_eq_true rawFrame00Block3661_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3661[255]!).singletonWord<(rawFrame00Block3662[0]!).singletonWord
            have hs : rawFrame00Block3661.size=256 := beq_iff_eq.mp rawFrame00Block3661_size_checked
            have hh := of_decide_eq_true rawFrame00Block3662_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3662[255]!).singletonWord<(rawFrame00Block3663[0]!).singletonWord
            have hs : rawFrame00Block3662.size=256 := beq_iff_eq.mp rawFrame00Block3662_size_checked
            have hh := of_decide_eq_true rawFrame00Block3663_boundary_checked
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
            change (rawFrame00Block3663[255]!).singletonWord<(rawFrame00Block3664[0]!).singletonWord
            have hs : rawFrame00Block3663.size=256 := beq_iff_eq.mp rawFrame00Block3663_size_checked
            have hh := of_decide_eq_true rawFrame00Block3664_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3664[255]!).singletonWord<(rawFrame00Block3665[0]!).singletonWord
            have hs : rawFrame00Block3664.size=256 := beq_iff_eq.mp rawFrame00Block3664_size_checked
            have hh := of_decide_eq_true rawFrame00Block3665_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3665[255]!).singletonWord<(rawFrame00Block3666[0]!).singletonWord
            have hs : rawFrame00Block3665.size=256 := beq_iff_eq.mp rawFrame00Block3665_size_checked
            have hh := of_decide_eq_true rawFrame00Block3666_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3666[255]!).singletonWord<(rawFrame00Block3667[0]!).singletonWord
            have hs : rawFrame00Block3666.size=256 := beq_iff_eq.mp rawFrame00Block3666_size_checked
            have hh := of_decide_eq_true rawFrame00Block3667_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3667[255]!).singletonWord<(rawFrame00Block3668[0]!).singletonWord
            have hs : rawFrame00Block3667.size=256 := beq_iff_eq.mp rawFrame00Block3667_size_checked
            have hh := of_decide_eq_true rawFrame00Block3668_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3668[255]!).singletonWord<(rawFrame00Block3669[0]!).singletonWord
            have hs : rawFrame00Block3668.size=256 := beq_iff_eq.mp rawFrame00Block3668_size_checked
            have hh := of_decide_eq_true rawFrame00Block3669_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3669[255]!).singletonWord<(rawFrame00Block3670[0]!).singletonWord
            have hs : rawFrame00Block3669.size=256 := beq_iff_eq.mp rawFrame00Block3669_size_checked
            have hh := of_decide_eq_true rawFrame00Block3670_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3670[255]!).singletonWord<(rawFrame00Block3671[0]!).singletonWord
            have hs : rawFrame00Block3670.size=256 := beq_iff_eq.mp rawFrame00Block3670_size_checked
            have hh := of_decide_eq_true rawFrame00Block3671_boundary_checked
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
            change (rawFrame00Block3671[255]!).singletonWord<(rawFrame00Block3672[0]!).singletonWord
            have hs : rawFrame00Block3671.size=256 := beq_iff_eq.mp rawFrame00Block3671_size_checked
            have hh := of_decide_eq_true rawFrame00Block3672_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3672[255]!).singletonWord<(rawFrame00Block3673[0]!).singletonWord
            have hs : rawFrame00Block3672.size=256 := beq_iff_eq.mp rawFrame00Block3672_size_checked
            have hh := of_decide_eq_true rawFrame00Block3673_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3673[255]!).singletonWord<(rawFrame00Block3674[0]!).singletonWord
            have hs : rawFrame00Block3673.size=256 := beq_iff_eq.mp rawFrame00Block3673_size_checked
            have hh := of_decide_eq_true rawFrame00Block3674_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3674[255]!).singletonWord<(rawFrame00Block3675[0]!).singletonWord
            have hs : rawFrame00Block3674.size=256 := beq_iff_eq.mp rawFrame00Block3674_size_checked
            have hh := of_decide_eq_true rawFrame00Block3675_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3675[255]!).singletonWord<(rawFrame00Block3676[0]!).singletonWord
            have hs : rawFrame00Block3675.size=256 := beq_iff_eq.mp rawFrame00Block3675_size_checked
            have hh := of_decide_eq_true rawFrame00Block3676_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3676[255]!).singletonWord<(rawFrame00Block3677[0]!).singletonWord
            have hs : rawFrame00Block3676.size=256 := beq_iff_eq.mp rawFrame00Block3676_size_checked
            have hh := of_decide_eq_true rawFrame00Block3677_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3677[255]!).singletonWord<(rawFrame00Block3678[0]!).singletonWord
            have hs : rawFrame00Block3677.size=256 := beq_iff_eq.mp rawFrame00Block3677_size_checked
            have hh := of_decide_eq_true rawFrame00Block3678_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3678[255]!).singletonWord<(rawFrame00Block3679[0]!).singletonWord
            have hs : rawFrame00Block3678.size=256 := beq_iff_eq.mp rawFrame00Block3678_size_checked
            have hh := of_decide_eq_true rawFrame00Block3679_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00114_checked
#print axioms RawPart00114_size
#print axioms RawPart00114_boundary

end TanukiP62.RawSyndromeCover.CertificateData
