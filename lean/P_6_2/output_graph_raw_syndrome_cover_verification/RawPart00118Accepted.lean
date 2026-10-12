import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00118Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part118Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part117Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00118_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00118Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3776=true
              exact rawFrame00Block3776_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3777=true
              exact rawFrame00Block3777_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3778=true
              exact rawFrame00Block3778_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3779=true
              exact rawFrame00Block3779_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3780=true
              exact rawFrame00Block3780_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3781=true
              exact rawFrame00Block3781_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3782=true
              exact rawFrame00Block3782_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3783=true
              exact rawFrame00Block3783_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3784=true
              exact rawFrame00Block3784_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3785=true
              exact rawFrame00Block3785_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3786=true
              exact rawFrame00Block3786_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3787=true
              exact rawFrame00Block3787_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3788=true
              exact rawFrame00Block3788_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3789=true
              exact rawFrame00Block3789_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3790=true
              exact rawFrame00Block3790_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3791=true
              exact rawFrame00Block3791_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3792=true
              exact rawFrame00Block3792_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3793=true
              exact rawFrame00Block3793_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3794=true
              exact rawFrame00Block3794_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3795=true
              exact rawFrame00Block3795_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3796=true
              exact rawFrame00Block3796_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3797=true
              exact rawFrame00Block3797_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3798=true
              exact rawFrame00Block3798_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3799=true
              exact rawFrame00Block3799_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3800=true
              exact rawFrame00Block3800_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3801=true
              exact rawFrame00Block3801_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3802=true
              exact rawFrame00Block3802_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3803=true
              exact rawFrame00Block3803_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3804=true
              exact rawFrame00Block3804_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3805=true
              exact rawFrame00Block3805_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3806=true
              exact rawFrame00Block3806_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3807=true
              exact rawFrame00Block3807_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00118Lookup b)=true
    rw [show rawPart00118Lookup b=#[] by simp only [rawPart00118Lookup,if_neg hc]]
    rfl

theorem RawPart00118_size (b : Nat) (hb : b<32) : (rawPart00118Lookup b).size=min 256 (1562275-256*(3776+b)) := by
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
              change rawFrame00Block3776.size=min 256 (1562275-256*(3776+0))
              have he : min 256 (1562275-256*(3776+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3776_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3777.size=min 256 (1562275-256*(3776+1))
              have he : min 256 (1562275-256*(3776+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3777_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3778.size=min 256 (1562275-256*(3776+2))
              have he : min 256 (1562275-256*(3776+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3778_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3779.size=min 256 (1562275-256*(3776+3))
              have he : min 256 (1562275-256*(3776+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3779_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3780.size=min 256 (1562275-256*(3776+4))
              have he : min 256 (1562275-256*(3776+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3780_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3781.size=min 256 (1562275-256*(3776+5))
              have he : min 256 (1562275-256*(3776+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3781_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3782.size=min 256 (1562275-256*(3776+6))
              have he : min 256 (1562275-256*(3776+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3782_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3783.size=min 256 (1562275-256*(3776+7))
              have he : min 256 (1562275-256*(3776+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3783_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3784.size=min 256 (1562275-256*(3776+8))
              have he : min 256 (1562275-256*(3776+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3784_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3785.size=min 256 (1562275-256*(3776+9))
              have he : min 256 (1562275-256*(3776+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3785_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3786.size=min 256 (1562275-256*(3776+10))
              have he : min 256 (1562275-256*(3776+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3786_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3787.size=min 256 (1562275-256*(3776+11))
              have he : min 256 (1562275-256*(3776+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3787_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3788.size=min 256 (1562275-256*(3776+12))
              have he : min 256 (1562275-256*(3776+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3788_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3789.size=min 256 (1562275-256*(3776+13))
              have he : min 256 (1562275-256*(3776+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3789_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3790.size=min 256 (1562275-256*(3776+14))
              have he : min 256 (1562275-256*(3776+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3790_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3791.size=min 256 (1562275-256*(3776+15))
              have he : min 256 (1562275-256*(3776+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3791_size_checked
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
              change rawFrame00Block3792.size=min 256 (1562275-256*(3776+16))
              have he : min 256 (1562275-256*(3776+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3792_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3793.size=min 256 (1562275-256*(3776+17))
              have he : min 256 (1562275-256*(3776+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3793_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3794.size=min 256 (1562275-256*(3776+18))
              have he : min 256 (1562275-256*(3776+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3794_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3795.size=min 256 (1562275-256*(3776+19))
              have he : min 256 (1562275-256*(3776+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3795_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3796.size=min 256 (1562275-256*(3776+20))
              have he : min 256 (1562275-256*(3776+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3796_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3797.size=min 256 (1562275-256*(3776+21))
              have he : min 256 (1562275-256*(3776+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3797_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3798.size=min 256 (1562275-256*(3776+22))
              have he : min 256 (1562275-256*(3776+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3798_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3799.size=min 256 (1562275-256*(3776+23))
              have he : min 256 (1562275-256*(3776+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3799_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3800.size=min 256 (1562275-256*(3776+24))
              have he : min 256 (1562275-256*(3776+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3800_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3801.size=min 256 (1562275-256*(3776+25))
              have he : min 256 (1562275-256*(3776+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3801_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3802.size=min 256 (1562275-256*(3776+26))
              have he : min 256 (1562275-256*(3776+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3802_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3803.size=min 256 (1562275-256*(3776+27))
              have he : min 256 (1562275-256*(3776+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3803_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3804.size=min 256 (1562275-256*(3776+28))
              have he : min 256 (1562275-256*(3776+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3804_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3805.size=min 256 (1562275-256*(3776+29))
              have he : min 256 (1562275-256*(3776+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3805_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3806.size=min 256 (1562275-256*(3776+30))
              have he : min 256 (1562275-256*(3776+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3806_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3807.size=min 256 (1562275-256*(3776+31))
              have he : min 256 (1562275-256*(3776+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3807_size_checked
  ·
    have he : 1562275≤256*(3776+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00118Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00118_boundary (b : Nat) (hb : b<32) (hpos : 0<3776+b) (hactive : 256*(3776+b)<1562275) :
    ((if b=0 then rawPart00118Previous else rawPart00118Lookup (b-1))[255]!).singletonWord <
      ((rawPart00118Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3775[255]!).singletonWord<(rawFrame00Block3776[0]!).singletonWord
            have hs : rawFrame00Block3775.size=256 := beq_iff_eq.mp rawFrame00Block3775_size_checked
            have hh := of_decide_eq_true rawFrame00Block3776_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3776[255]!).singletonWord<(rawFrame00Block3777[0]!).singletonWord
            have hs : rawFrame00Block3776.size=256 := beq_iff_eq.mp rawFrame00Block3776_size_checked
            have hh := of_decide_eq_true rawFrame00Block3777_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3777[255]!).singletonWord<(rawFrame00Block3778[0]!).singletonWord
            have hs : rawFrame00Block3777.size=256 := beq_iff_eq.mp rawFrame00Block3777_size_checked
            have hh := of_decide_eq_true rawFrame00Block3778_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3778[255]!).singletonWord<(rawFrame00Block3779[0]!).singletonWord
            have hs : rawFrame00Block3778.size=256 := beq_iff_eq.mp rawFrame00Block3778_size_checked
            have hh := of_decide_eq_true rawFrame00Block3779_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3779[255]!).singletonWord<(rawFrame00Block3780[0]!).singletonWord
            have hs : rawFrame00Block3779.size=256 := beq_iff_eq.mp rawFrame00Block3779_size_checked
            have hh := of_decide_eq_true rawFrame00Block3780_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3780[255]!).singletonWord<(rawFrame00Block3781[0]!).singletonWord
            have hs : rawFrame00Block3780.size=256 := beq_iff_eq.mp rawFrame00Block3780_size_checked
            have hh := of_decide_eq_true rawFrame00Block3781_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3781[255]!).singletonWord<(rawFrame00Block3782[0]!).singletonWord
            have hs : rawFrame00Block3781.size=256 := beq_iff_eq.mp rawFrame00Block3781_size_checked
            have hh := of_decide_eq_true rawFrame00Block3782_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3782[255]!).singletonWord<(rawFrame00Block3783[0]!).singletonWord
            have hs : rawFrame00Block3782.size=256 := beq_iff_eq.mp rawFrame00Block3782_size_checked
            have hh := of_decide_eq_true rawFrame00Block3783_boundary_checked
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
            change (rawFrame00Block3783[255]!).singletonWord<(rawFrame00Block3784[0]!).singletonWord
            have hs : rawFrame00Block3783.size=256 := beq_iff_eq.mp rawFrame00Block3783_size_checked
            have hh := of_decide_eq_true rawFrame00Block3784_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3784[255]!).singletonWord<(rawFrame00Block3785[0]!).singletonWord
            have hs : rawFrame00Block3784.size=256 := beq_iff_eq.mp rawFrame00Block3784_size_checked
            have hh := of_decide_eq_true rawFrame00Block3785_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3785[255]!).singletonWord<(rawFrame00Block3786[0]!).singletonWord
            have hs : rawFrame00Block3785.size=256 := beq_iff_eq.mp rawFrame00Block3785_size_checked
            have hh := of_decide_eq_true rawFrame00Block3786_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3786[255]!).singletonWord<(rawFrame00Block3787[0]!).singletonWord
            have hs : rawFrame00Block3786.size=256 := beq_iff_eq.mp rawFrame00Block3786_size_checked
            have hh := of_decide_eq_true rawFrame00Block3787_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3787[255]!).singletonWord<(rawFrame00Block3788[0]!).singletonWord
            have hs : rawFrame00Block3787.size=256 := beq_iff_eq.mp rawFrame00Block3787_size_checked
            have hh := of_decide_eq_true rawFrame00Block3788_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3788[255]!).singletonWord<(rawFrame00Block3789[0]!).singletonWord
            have hs : rawFrame00Block3788.size=256 := beq_iff_eq.mp rawFrame00Block3788_size_checked
            have hh := of_decide_eq_true rawFrame00Block3789_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3789[255]!).singletonWord<(rawFrame00Block3790[0]!).singletonWord
            have hs : rawFrame00Block3789.size=256 := beq_iff_eq.mp rawFrame00Block3789_size_checked
            have hh := of_decide_eq_true rawFrame00Block3790_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3790[255]!).singletonWord<(rawFrame00Block3791[0]!).singletonWord
            have hs : rawFrame00Block3790.size=256 := beq_iff_eq.mp rawFrame00Block3790_size_checked
            have hh := of_decide_eq_true rawFrame00Block3791_boundary_checked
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
            change (rawFrame00Block3791[255]!).singletonWord<(rawFrame00Block3792[0]!).singletonWord
            have hs : rawFrame00Block3791.size=256 := beq_iff_eq.mp rawFrame00Block3791_size_checked
            have hh := of_decide_eq_true rawFrame00Block3792_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3792[255]!).singletonWord<(rawFrame00Block3793[0]!).singletonWord
            have hs : rawFrame00Block3792.size=256 := beq_iff_eq.mp rawFrame00Block3792_size_checked
            have hh := of_decide_eq_true rawFrame00Block3793_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3793[255]!).singletonWord<(rawFrame00Block3794[0]!).singletonWord
            have hs : rawFrame00Block3793.size=256 := beq_iff_eq.mp rawFrame00Block3793_size_checked
            have hh := of_decide_eq_true rawFrame00Block3794_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3794[255]!).singletonWord<(rawFrame00Block3795[0]!).singletonWord
            have hs : rawFrame00Block3794.size=256 := beq_iff_eq.mp rawFrame00Block3794_size_checked
            have hh := of_decide_eq_true rawFrame00Block3795_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3795[255]!).singletonWord<(rawFrame00Block3796[0]!).singletonWord
            have hs : rawFrame00Block3795.size=256 := beq_iff_eq.mp rawFrame00Block3795_size_checked
            have hh := of_decide_eq_true rawFrame00Block3796_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3796[255]!).singletonWord<(rawFrame00Block3797[0]!).singletonWord
            have hs : rawFrame00Block3796.size=256 := beq_iff_eq.mp rawFrame00Block3796_size_checked
            have hh := of_decide_eq_true rawFrame00Block3797_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3797[255]!).singletonWord<(rawFrame00Block3798[0]!).singletonWord
            have hs : rawFrame00Block3797.size=256 := beq_iff_eq.mp rawFrame00Block3797_size_checked
            have hh := of_decide_eq_true rawFrame00Block3798_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3798[255]!).singletonWord<(rawFrame00Block3799[0]!).singletonWord
            have hs : rawFrame00Block3798.size=256 := beq_iff_eq.mp rawFrame00Block3798_size_checked
            have hh := of_decide_eq_true rawFrame00Block3799_boundary_checked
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
            change (rawFrame00Block3799[255]!).singletonWord<(rawFrame00Block3800[0]!).singletonWord
            have hs : rawFrame00Block3799.size=256 := beq_iff_eq.mp rawFrame00Block3799_size_checked
            have hh := of_decide_eq_true rawFrame00Block3800_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3800[255]!).singletonWord<(rawFrame00Block3801[0]!).singletonWord
            have hs : rawFrame00Block3800.size=256 := beq_iff_eq.mp rawFrame00Block3800_size_checked
            have hh := of_decide_eq_true rawFrame00Block3801_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3801[255]!).singletonWord<(rawFrame00Block3802[0]!).singletonWord
            have hs : rawFrame00Block3801.size=256 := beq_iff_eq.mp rawFrame00Block3801_size_checked
            have hh := of_decide_eq_true rawFrame00Block3802_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3802[255]!).singletonWord<(rawFrame00Block3803[0]!).singletonWord
            have hs : rawFrame00Block3802.size=256 := beq_iff_eq.mp rawFrame00Block3802_size_checked
            have hh := of_decide_eq_true rawFrame00Block3803_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3803[255]!).singletonWord<(rawFrame00Block3804[0]!).singletonWord
            have hs : rawFrame00Block3803.size=256 := beq_iff_eq.mp rawFrame00Block3803_size_checked
            have hh := of_decide_eq_true rawFrame00Block3804_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3804[255]!).singletonWord<(rawFrame00Block3805[0]!).singletonWord
            have hs : rawFrame00Block3804.size=256 := beq_iff_eq.mp rawFrame00Block3804_size_checked
            have hh := of_decide_eq_true rawFrame00Block3805_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3805[255]!).singletonWord<(rawFrame00Block3806[0]!).singletonWord
            have hs : rawFrame00Block3805.size=256 := beq_iff_eq.mp rawFrame00Block3805_size_checked
            have hh := of_decide_eq_true rawFrame00Block3806_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3806[255]!).singletonWord<(rawFrame00Block3807[0]!).singletonWord
            have hs : rawFrame00Block3806.size=256 := beq_iff_eq.mp rawFrame00Block3806_size_checked
            have hh := of_decide_eq_true rawFrame00Block3807_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00118_checked
#print axioms RawPart00118_size
#print axioms RawPart00118_boundary

end TanukiP62.RawSyndromeCover.CertificateData
