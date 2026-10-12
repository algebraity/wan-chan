import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00115Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part115Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part114Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00115_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00115Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3680=true
              exact rawFrame00Block3680_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3681=true
              exact rawFrame00Block3681_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3682=true
              exact rawFrame00Block3682_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3683=true
              exact rawFrame00Block3683_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3684=true
              exact rawFrame00Block3684_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3685=true
              exact rawFrame00Block3685_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3686=true
              exact rawFrame00Block3686_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3687=true
              exact rawFrame00Block3687_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3688=true
              exact rawFrame00Block3688_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3689=true
              exact rawFrame00Block3689_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3690=true
              exact rawFrame00Block3690_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3691=true
              exact rawFrame00Block3691_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3692=true
              exact rawFrame00Block3692_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3693=true
              exact rawFrame00Block3693_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3694=true
              exact rawFrame00Block3694_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3695=true
              exact rawFrame00Block3695_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3696=true
              exact rawFrame00Block3696_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3697=true
              exact rawFrame00Block3697_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3698=true
              exact rawFrame00Block3698_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3699=true
              exact rawFrame00Block3699_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3700=true
              exact rawFrame00Block3700_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3701=true
              exact rawFrame00Block3701_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3702=true
              exact rawFrame00Block3702_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3703=true
              exact rawFrame00Block3703_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3704=true
              exact rawFrame00Block3704_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3705=true
              exact rawFrame00Block3705_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3706=true
              exact rawFrame00Block3706_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3707=true
              exact rawFrame00Block3707_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3708=true
              exact rawFrame00Block3708_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3709=true
              exact rawFrame00Block3709_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3710=true
              exact rawFrame00Block3710_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3711=true
              exact rawFrame00Block3711_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00115Lookup b)=true
    rw [show rawPart00115Lookup b=#[] by simp only [rawPart00115Lookup,if_neg hc]]
    rfl

theorem RawPart00115_size (b : Nat) (hb : b<32) : (rawPart00115Lookup b).size=min 256 (1562275-256*(3680+b)) := by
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
              change rawFrame00Block3680.size=min 256 (1562275-256*(3680+0))
              have he : min 256 (1562275-256*(3680+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3680_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3681.size=min 256 (1562275-256*(3680+1))
              have he : min 256 (1562275-256*(3680+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3681_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3682.size=min 256 (1562275-256*(3680+2))
              have he : min 256 (1562275-256*(3680+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3682_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3683.size=min 256 (1562275-256*(3680+3))
              have he : min 256 (1562275-256*(3680+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3683_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3684.size=min 256 (1562275-256*(3680+4))
              have he : min 256 (1562275-256*(3680+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3684_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3685.size=min 256 (1562275-256*(3680+5))
              have he : min 256 (1562275-256*(3680+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3685_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3686.size=min 256 (1562275-256*(3680+6))
              have he : min 256 (1562275-256*(3680+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3686_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3687.size=min 256 (1562275-256*(3680+7))
              have he : min 256 (1562275-256*(3680+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3687_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3688.size=min 256 (1562275-256*(3680+8))
              have he : min 256 (1562275-256*(3680+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3688_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3689.size=min 256 (1562275-256*(3680+9))
              have he : min 256 (1562275-256*(3680+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3689_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3690.size=min 256 (1562275-256*(3680+10))
              have he : min 256 (1562275-256*(3680+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3690_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3691.size=min 256 (1562275-256*(3680+11))
              have he : min 256 (1562275-256*(3680+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3691_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3692.size=min 256 (1562275-256*(3680+12))
              have he : min 256 (1562275-256*(3680+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3692_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3693.size=min 256 (1562275-256*(3680+13))
              have he : min 256 (1562275-256*(3680+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3693_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3694.size=min 256 (1562275-256*(3680+14))
              have he : min 256 (1562275-256*(3680+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3694_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3695.size=min 256 (1562275-256*(3680+15))
              have he : min 256 (1562275-256*(3680+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3695_size_checked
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
              change rawFrame00Block3696.size=min 256 (1562275-256*(3680+16))
              have he : min 256 (1562275-256*(3680+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3696_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3697.size=min 256 (1562275-256*(3680+17))
              have he : min 256 (1562275-256*(3680+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3697_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3698.size=min 256 (1562275-256*(3680+18))
              have he : min 256 (1562275-256*(3680+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3698_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3699.size=min 256 (1562275-256*(3680+19))
              have he : min 256 (1562275-256*(3680+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3699_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3700.size=min 256 (1562275-256*(3680+20))
              have he : min 256 (1562275-256*(3680+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3700_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3701.size=min 256 (1562275-256*(3680+21))
              have he : min 256 (1562275-256*(3680+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3701_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3702.size=min 256 (1562275-256*(3680+22))
              have he : min 256 (1562275-256*(3680+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3702_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3703.size=min 256 (1562275-256*(3680+23))
              have he : min 256 (1562275-256*(3680+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3703_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3704.size=min 256 (1562275-256*(3680+24))
              have he : min 256 (1562275-256*(3680+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3704_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3705.size=min 256 (1562275-256*(3680+25))
              have he : min 256 (1562275-256*(3680+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3705_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3706.size=min 256 (1562275-256*(3680+26))
              have he : min 256 (1562275-256*(3680+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3706_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3707.size=min 256 (1562275-256*(3680+27))
              have he : min 256 (1562275-256*(3680+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3707_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3708.size=min 256 (1562275-256*(3680+28))
              have he : min 256 (1562275-256*(3680+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3708_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3709.size=min 256 (1562275-256*(3680+29))
              have he : min 256 (1562275-256*(3680+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3709_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3710.size=min 256 (1562275-256*(3680+30))
              have he : min 256 (1562275-256*(3680+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3710_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3711.size=min 256 (1562275-256*(3680+31))
              have he : min 256 (1562275-256*(3680+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3711_size_checked
  ·
    have he : 1562275≤256*(3680+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00115Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00115_boundary (b : Nat) (hb : b<32) (hpos : 0<3680+b) (hactive : 256*(3680+b)<1562275) :
    ((if b=0 then rawPart00115Previous else rawPart00115Lookup (b-1))[255]!).singletonWord <
      ((rawPart00115Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3679[255]!).singletonWord<(rawFrame00Block3680[0]!).singletonWord
            have hs : rawFrame00Block3679.size=256 := beq_iff_eq.mp rawFrame00Block3679_size_checked
            have hh := of_decide_eq_true rawFrame00Block3680_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3680[255]!).singletonWord<(rawFrame00Block3681[0]!).singletonWord
            have hs : rawFrame00Block3680.size=256 := beq_iff_eq.mp rawFrame00Block3680_size_checked
            have hh := of_decide_eq_true rawFrame00Block3681_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3681[255]!).singletonWord<(rawFrame00Block3682[0]!).singletonWord
            have hs : rawFrame00Block3681.size=256 := beq_iff_eq.mp rawFrame00Block3681_size_checked
            have hh := of_decide_eq_true rawFrame00Block3682_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3682[255]!).singletonWord<(rawFrame00Block3683[0]!).singletonWord
            have hs : rawFrame00Block3682.size=256 := beq_iff_eq.mp rawFrame00Block3682_size_checked
            have hh := of_decide_eq_true rawFrame00Block3683_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3683[255]!).singletonWord<(rawFrame00Block3684[0]!).singletonWord
            have hs : rawFrame00Block3683.size=256 := beq_iff_eq.mp rawFrame00Block3683_size_checked
            have hh := of_decide_eq_true rawFrame00Block3684_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3684[255]!).singletonWord<(rawFrame00Block3685[0]!).singletonWord
            have hs : rawFrame00Block3684.size=256 := beq_iff_eq.mp rawFrame00Block3684_size_checked
            have hh := of_decide_eq_true rawFrame00Block3685_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3685[255]!).singletonWord<(rawFrame00Block3686[0]!).singletonWord
            have hs : rawFrame00Block3685.size=256 := beq_iff_eq.mp rawFrame00Block3685_size_checked
            have hh := of_decide_eq_true rawFrame00Block3686_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3686[255]!).singletonWord<(rawFrame00Block3687[0]!).singletonWord
            have hs : rawFrame00Block3686.size=256 := beq_iff_eq.mp rawFrame00Block3686_size_checked
            have hh := of_decide_eq_true rawFrame00Block3687_boundary_checked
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
            change (rawFrame00Block3687[255]!).singletonWord<(rawFrame00Block3688[0]!).singletonWord
            have hs : rawFrame00Block3687.size=256 := beq_iff_eq.mp rawFrame00Block3687_size_checked
            have hh := of_decide_eq_true rawFrame00Block3688_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3688[255]!).singletonWord<(rawFrame00Block3689[0]!).singletonWord
            have hs : rawFrame00Block3688.size=256 := beq_iff_eq.mp rawFrame00Block3688_size_checked
            have hh := of_decide_eq_true rawFrame00Block3689_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3689[255]!).singletonWord<(rawFrame00Block3690[0]!).singletonWord
            have hs : rawFrame00Block3689.size=256 := beq_iff_eq.mp rawFrame00Block3689_size_checked
            have hh := of_decide_eq_true rawFrame00Block3690_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3690[255]!).singletonWord<(rawFrame00Block3691[0]!).singletonWord
            have hs : rawFrame00Block3690.size=256 := beq_iff_eq.mp rawFrame00Block3690_size_checked
            have hh := of_decide_eq_true rawFrame00Block3691_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3691[255]!).singletonWord<(rawFrame00Block3692[0]!).singletonWord
            have hs : rawFrame00Block3691.size=256 := beq_iff_eq.mp rawFrame00Block3691_size_checked
            have hh := of_decide_eq_true rawFrame00Block3692_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3692[255]!).singletonWord<(rawFrame00Block3693[0]!).singletonWord
            have hs : rawFrame00Block3692.size=256 := beq_iff_eq.mp rawFrame00Block3692_size_checked
            have hh := of_decide_eq_true rawFrame00Block3693_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3693[255]!).singletonWord<(rawFrame00Block3694[0]!).singletonWord
            have hs : rawFrame00Block3693.size=256 := beq_iff_eq.mp rawFrame00Block3693_size_checked
            have hh := of_decide_eq_true rawFrame00Block3694_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3694[255]!).singletonWord<(rawFrame00Block3695[0]!).singletonWord
            have hs : rawFrame00Block3694.size=256 := beq_iff_eq.mp rawFrame00Block3694_size_checked
            have hh := of_decide_eq_true rawFrame00Block3695_boundary_checked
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
            change (rawFrame00Block3695[255]!).singletonWord<(rawFrame00Block3696[0]!).singletonWord
            have hs : rawFrame00Block3695.size=256 := beq_iff_eq.mp rawFrame00Block3695_size_checked
            have hh := of_decide_eq_true rawFrame00Block3696_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3696[255]!).singletonWord<(rawFrame00Block3697[0]!).singletonWord
            have hs : rawFrame00Block3696.size=256 := beq_iff_eq.mp rawFrame00Block3696_size_checked
            have hh := of_decide_eq_true rawFrame00Block3697_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3697[255]!).singletonWord<(rawFrame00Block3698[0]!).singletonWord
            have hs : rawFrame00Block3697.size=256 := beq_iff_eq.mp rawFrame00Block3697_size_checked
            have hh := of_decide_eq_true rawFrame00Block3698_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3698[255]!).singletonWord<(rawFrame00Block3699[0]!).singletonWord
            have hs : rawFrame00Block3698.size=256 := beq_iff_eq.mp rawFrame00Block3698_size_checked
            have hh := of_decide_eq_true rawFrame00Block3699_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3699[255]!).singletonWord<(rawFrame00Block3700[0]!).singletonWord
            have hs : rawFrame00Block3699.size=256 := beq_iff_eq.mp rawFrame00Block3699_size_checked
            have hh := of_decide_eq_true rawFrame00Block3700_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3700[255]!).singletonWord<(rawFrame00Block3701[0]!).singletonWord
            have hs : rawFrame00Block3700.size=256 := beq_iff_eq.mp rawFrame00Block3700_size_checked
            have hh := of_decide_eq_true rawFrame00Block3701_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3701[255]!).singletonWord<(rawFrame00Block3702[0]!).singletonWord
            have hs : rawFrame00Block3701.size=256 := beq_iff_eq.mp rawFrame00Block3701_size_checked
            have hh := of_decide_eq_true rawFrame00Block3702_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3702[255]!).singletonWord<(rawFrame00Block3703[0]!).singletonWord
            have hs : rawFrame00Block3702.size=256 := beq_iff_eq.mp rawFrame00Block3702_size_checked
            have hh := of_decide_eq_true rawFrame00Block3703_boundary_checked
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
            change (rawFrame00Block3703[255]!).singletonWord<(rawFrame00Block3704[0]!).singletonWord
            have hs : rawFrame00Block3703.size=256 := beq_iff_eq.mp rawFrame00Block3703_size_checked
            have hh := of_decide_eq_true rawFrame00Block3704_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3704[255]!).singletonWord<(rawFrame00Block3705[0]!).singletonWord
            have hs : rawFrame00Block3704.size=256 := beq_iff_eq.mp rawFrame00Block3704_size_checked
            have hh := of_decide_eq_true rawFrame00Block3705_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3705[255]!).singletonWord<(rawFrame00Block3706[0]!).singletonWord
            have hs : rawFrame00Block3705.size=256 := beq_iff_eq.mp rawFrame00Block3705_size_checked
            have hh := of_decide_eq_true rawFrame00Block3706_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3706[255]!).singletonWord<(rawFrame00Block3707[0]!).singletonWord
            have hs : rawFrame00Block3706.size=256 := beq_iff_eq.mp rawFrame00Block3706_size_checked
            have hh := of_decide_eq_true rawFrame00Block3707_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3707[255]!).singletonWord<(rawFrame00Block3708[0]!).singletonWord
            have hs : rawFrame00Block3707.size=256 := beq_iff_eq.mp rawFrame00Block3707_size_checked
            have hh := of_decide_eq_true rawFrame00Block3708_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3708[255]!).singletonWord<(rawFrame00Block3709[0]!).singletonWord
            have hs : rawFrame00Block3708.size=256 := beq_iff_eq.mp rawFrame00Block3708_size_checked
            have hh := of_decide_eq_true rawFrame00Block3709_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3709[255]!).singletonWord<(rawFrame00Block3710[0]!).singletonWord
            have hs : rawFrame00Block3709.size=256 := beq_iff_eq.mp rawFrame00Block3709_size_checked
            have hh := of_decide_eq_true rawFrame00Block3710_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3710[255]!).singletonWord<(rawFrame00Block3711[0]!).singletonWord
            have hs : rawFrame00Block3710.size=256 := beq_iff_eq.mp rawFrame00Block3710_size_checked
            have hh := of_decide_eq_true rawFrame00Block3711_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00115_checked
#print axioms RawPart00115_size
#print axioms RawPart00115_boundary

end TanukiP62.RawSyndromeCover.CertificateData
