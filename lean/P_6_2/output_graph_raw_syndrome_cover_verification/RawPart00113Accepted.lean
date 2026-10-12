import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00113Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part113Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part112Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00113_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00113Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3616=true
              exact rawFrame00Block3616_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3617=true
              exact rawFrame00Block3617_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3618=true
              exact rawFrame00Block3618_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3619=true
              exact rawFrame00Block3619_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3620=true
              exact rawFrame00Block3620_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3621=true
              exact rawFrame00Block3621_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3622=true
              exact rawFrame00Block3622_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3623=true
              exact rawFrame00Block3623_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3624=true
              exact rawFrame00Block3624_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3625=true
              exact rawFrame00Block3625_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3626=true
              exact rawFrame00Block3626_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3627=true
              exact rawFrame00Block3627_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3628=true
              exact rawFrame00Block3628_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3629=true
              exact rawFrame00Block3629_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3630=true
              exact rawFrame00Block3630_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3631=true
              exact rawFrame00Block3631_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3632=true
              exact rawFrame00Block3632_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3633=true
              exact rawFrame00Block3633_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3634=true
              exact rawFrame00Block3634_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3635=true
              exact rawFrame00Block3635_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3636=true
              exact rawFrame00Block3636_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3637=true
              exact rawFrame00Block3637_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3638=true
              exact rawFrame00Block3638_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3639=true
              exact rawFrame00Block3639_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3640=true
              exact rawFrame00Block3640_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3641=true
              exact rawFrame00Block3641_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3642=true
              exact rawFrame00Block3642_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3643=true
              exact rawFrame00Block3643_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3644=true
              exact rawFrame00Block3644_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3645=true
              exact rawFrame00Block3645_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3646=true
              exact rawFrame00Block3646_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3647=true
              exact rawFrame00Block3647_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00113Lookup b)=true
    rw [show rawPart00113Lookup b=#[] by simp only [rawPart00113Lookup,if_neg hc]]
    rfl

theorem RawPart00113_size (b : Nat) (hb : b<32) : (rawPart00113Lookup b).size=min 256 (1562275-256*(3616+b)) := by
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
              change rawFrame00Block3616.size=min 256 (1562275-256*(3616+0))
              have he : min 256 (1562275-256*(3616+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3616_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3617.size=min 256 (1562275-256*(3616+1))
              have he : min 256 (1562275-256*(3616+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3617_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3618.size=min 256 (1562275-256*(3616+2))
              have he : min 256 (1562275-256*(3616+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3618_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3619.size=min 256 (1562275-256*(3616+3))
              have he : min 256 (1562275-256*(3616+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3619_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3620.size=min 256 (1562275-256*(3616+4))
              have he : min 256 (1562275-256*(3616+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3620_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3621.size=min 256 (1562275-256*(3616+5))
              have he : min 256 (1562275-256*(3616+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3621_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3622.size=min 256 (1562275-256*(3616+6))
              have he : min 256 (1562275-256*(3616+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3622_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3623.size=min 256 (1562275-256*(3616+7))
              have he : min 256 (1562275-256*(3616+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3623_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3624.size=min 256 (1562275-256*(3616+8))
              have he : min 256 (1562275-256*(3616+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3624_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3625.size=min 256 (1562275-256*(3616+9))
              have he : min 256 (1562275-256*(3616+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3625_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3626.size=min 256 (1562275-256*(3616+10))
              have he : min 256 (1562275-256*(3616+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3626_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3627.size=min 256 (1562275-256*(3616+11))
              have he : min 256 (1562275-256*(3616+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3627_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3628.size=min 256 (1562275-256*(3616+12))
              have he : min 256 (1562275-256*(3616+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3628_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3629.size=min 256 (1562275-256*(3616+13))
              have he : min 256 (1562275-256*(3616+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3629_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3630.size=min 256 (1562275-256*(3616+14))
              have he : min 256 (1562275-256*(3616+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3630_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3631.size=min 256 (1562275-256*(3616+15))
              have he : min 256 (1562275-256*(3616+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3631_size_checked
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
              change rawFrame00Block3632.size=min 256 (1562275-256*(3616+16))
              have he : min 256 (1562275-256*(3616+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3632_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3633.size=min 256 (1562275-256*(3616+17))
              have he : min 256 (1562275-256*(3616+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3633_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3634.size=min 256 (1562275-256*(3616+18))
              have he : min 256 (1562275-256*(3616+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3634_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3635.size=min 256 (1562275-256*(3616+19))
              have he : min 256 (1562275-256*(3616+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3635_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3636.size=min 256 (1562275-256*(3616+20))
              have he : min 256 (1562275-256*(3616+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3636_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3637.size=min 256 (1562275-256*(3616+21))
              have he : min 256 (1562275-256*(3616+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3637_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3638.size=min 256 (1562275-256*(3616+22))
              have he : min 256 (1562275-256*(3616+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3638_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3639.size=min 256 (1562275-256*(3616+23))
              have he : min 256 (1562275-256*(3616+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3639_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3640.size=min 256 (1562275-256*(3616+24))
              have he : min 256 (1562275-256*(3616+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3640_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3641.size=min 256 (1562275-256*(3616+25))
              have he : min 256 (1562275-256*(3616+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3641_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3642.size=min 256 (1562275-256*(3616+26))
              have he : min 256 (1562275-256*(3616+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3642_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3643.size=min 256 (1562275-256*(3616+27))
              have he : min 256 (1562275-256*(3616+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3643_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3644.size=min 256 (1562275-256*(3616+28))
              have he : min 256 (1562275-256*(3616+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3644_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3645.size=min 256 (1562275-256*(3616+29))
              have he : min 256 (1562275-256*(3616+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3645_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3646.size=min 256 (1562275-256*(3616+30))
              have he : min 256 (1562275-256*(3616+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3646_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3647.size=min 256 (1562275-256*(3616+31))
              have he : min 256 (1562275-256*(3616+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3647_size_checked
  ·
    have he : 1562275≤256*(3616+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00113Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00113_boundary (b : Nat) (hb : b<32) (hpos : 0<3616+b) (hactive : 256*(3616+b)<1562275) :
    ((if b=0 then rawPart00113Previous else rawPart00113Lookup (b-1))[255]!).singletonWord <
      ((rawPart00113Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3615[255]!).singletonWord<(rawFrame00Block3616[0]!).singletonWord
            have hs : rawFrame00Block3615.size=256 := beq_iff_eq.mp rawFrame00Block3615_size_checked
            have hh := of_decide_eq_true rawFrame00Block3616_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3616[255]!).singletonWord<(rawFrame00Block3617[0]!).singletonWord
            have hs : rawFrame00Block3616.size=256 := beq_iff_eq.mp rawFrame00Block3616_size_checked
            have hh := of_decide_eq_true rawFrame00Block3617_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3617[255]!).singletonWord<(rawFrame00Block3618[0]!).singletonWord
            have hs : rawFrame00Block3617.size=256 := beq_iff_eq.mp rawFrame00Block3617_size_checked
            have hh := of_decide_eq_true rawFrame00Block3618_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3618[255]!).singletonWord<(rawFrame00Block3619[0]!).singletonWord
            have hs : rawFrame00Block3618.size=256 := beq_iff_eq.mp rawFrame00Block3618_size_checked
            have hh := of_decide_eq_true rawFrame00Block3619_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3619[255]!).singletonWord<(rawFrame00Block3620[0]!).singletonWord
            have hs : rawFrame00Block3619.size=256 := beq_iff_eq.mp rawFrame00Block3619_size_checked
            have hh := of_decide_eq_true rawFrame00Block3620_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3620[255]!).singletonWord<(rawFrame00Block3621[0]!).singletonWord
            have hs : rawFrame00Block3620.size=256 := beq_iff_eq.mp rawFrame00Block3620_size_checked
            have hh := of_decide_eq_true rawFrame00Block3621_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3621[255]!).singletonWord<(rawFrame00Block3622[0]!).singletonWord
            have hs : rawFrame00Block3621.size=256 := beq_iff_eq.mp rawFrame00Block3621_size_checked
            have hh := of_decide_eq_true rawFrame00Block3622_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3622[255]!).singletonWord<(rawFrame00Block3623[0]!).singletonWord
            have hs : rawFrame00Block3622.size=256 := beq_iff_eq.mp rawFrame00Block3622_size_checked
            have hh := of_decide_eq_true rawFrame00Block3623_boundary_checked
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
            change (rawFrame00Block3623[255]!).singletonWord<(rawFrame00Block3624[0]!).singletonWord
            have hs : rawFrame00Block3623.size=256 := beq_iff_eq.mp rawFrame00Block3623_size_checked
            have hh := of_decide_eq_true rawFrame00Block3624_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3624[255]!).singletonWord<(rawFrame00Block3625[0]!).singletonWord
            have hs : rawFrame00Block3624.size=256 := beq_iff_eq.mp rawFrame00Block3624_size_checked
            have hh := of_decide_eq_true rawFrame00Block3625_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3625[255]!).singletonWord<(rawFrame00Block3626[0]!).singletonWord
            have hs : rawFrame00Block3625.size=256 := beq_iff_eq.mp rawFrame00Block3625_size_checked
            have hh := of_decide_eq_true rawFrame00Block3626_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3626[255]!).singletonWord<(rawFrame00Block3627[0]!).singletonWord
            have hs : rawFrame00Block3626.size=256 := beq_iff_eq.mp rawFrame00Block3626_size_checked
            have hh := of_decide_eq_true rawFrame00Block3627_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3627[255]!).singletonWord<(rawFrame00Block3628[0]!).singletonWord
            have hs : rawFrame00Block3627.size=256 := beq_iff_eq.mp rawFrame00Block3627_size_checked
            have hh := of_decide_eq_true rawFrame00Block3628_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3628[255]!).singletonWord<(rawFrame00Block3629[0]!).singletonWord
            have hs : rawFrame00Block3628.size=256 := beq_iff_eq.mp rawFrame00Block3628_size_checked
            have hh := of_decide_eq_true rawFrame00Block3629_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3629[255]!).singletonWord<(rawFrame00Block3630[0]!).singletonWord
            have hs : rawFrame00Block3629.size=256 := beq_iff_eq.mp rawFrame00Block3629_size_checked
            have hh := of_decide_eq_true rawFrame00Block3630_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3630[255]!).singletonWord<(rawFrame00Block3631[0]!).singletonWord
            have hs : rawFrame00Block3630.size=256 := beq_iff_eq.mp rawFrame00Block3630_size_checked
            have hh := of_decide_eq_true rawFrame00Block3631_boundary_checked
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
            change (rawFrame00Block3631[255]!).singletonWord<(rawFrame00Block3632[0]!).singletonWord
            have hs : rawFrame00Block3631.size=256 := beq_iff_eq.mp rawFrame00Block3631_size_checked
            have hh := of_decide_eq_true rawFrame00Block3632_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3632[255]!).singletonWord<(rawFrame00Block3633[0]!).singletonWord
            have hs : rawFrame00Block3632.size=256 := beq_iff_eq.mp rawFrame00Block3632_size_checked
            have hh := of_decide_eq_true rawFrame00Block3633_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3633[255]!).singletonWord<(rawFrame00Block3634[0]!).singletonWord
            have hs : rawFrame00Block3633.size=256 := beq_iff_eq.mp rawFrame00Block3633_size_checked
            have hh := of_decide_eq_true rawFrame00Block3634_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3634[255]!).singletonWord<(rawFrame00Block3635[0]!).singletonWord
            have hs : rawFrame00Block3634.size=256 := beq_iff_eq.mp rawFrame00Block3634_size_checked
            have hh := of_decide_eq_true rawFrame00Block3635_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3635[255]!).singletonWord<(rawFrame00Block3636[0]!).singletonWord
            have hs : rawFrame00Block3635.size=256 := beq_iff_eq.mp rawFrame00Block3635_size_checked
            have hh := of_decide_eq_true rawFrame00Block3636_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3636[255]!).singletonWord<(rawFrame00Block3637[0]!).singletonWord
            have hs : rawFrame00Block3636.size=256 := beq_iff_eq.mp rawFrame00Block3636_size_checked
            have hh := of_decide_eq_true rawFrame00Block3637_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3637[255]!).singletonWord<(rawFrame00Block3638[0]!).singletonWord
            have hs : rawFrame00Block3637.size=256 := beq_iff_eq.mp rawFrame00Block3637_size_checked
            have hh := of_decide_eq_true rawFrame00Block3638_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3638[255]!).singletonWord<(rawFrame00Block3639[0]!).singletonWord
            have hs : rawFrame00Block3638.size=256 := beq_iff_eq.mp rawFrame00Block3638_size_checked
            have hh := of_decide_eq_true rawFrame00Block3639_boundary_checked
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
            change (rawFrame00Block3639[255]!).singletonWord<(rawFrame00Block3640[0]!).singletonWord
            have hs : rawFrame00Block3639.size=256 := beq_iff_eq.mp rawFrame00Block3639_size_checked
            have hh := of_decide_eq_true rawFrame00Block3640_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3640[255]!).singletonWord<(rawFrame00Block3641[0]!).singletonWord
            have hs : rawFrame00Block3640.size=256 := beq_iff_eq.mp rawFrame00Block3640_size_checked
            have hh := of_decide_eq_true rawFrame00Block3641_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3641[255]!).singletonWord<(rawFrame00Block3642[0]!).singletonWord
            have hs : rawFrame00Block3641.size=256 := beq_iff_eq.mp rawFrame00Block3641_size_checked
            have hh := of_decide_eq_true rawFrame00Block3642_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3642[255]!).singletonWord<(rawFrame00Block3643[0]!).singletonWord
            have hs : rawFrame00Block3642.size=256 := beq_iff_eq.mp rawFrame00Block3642_size_checked
            have hh := of_decide_eq_true rawFrame00Block3643_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3643[255]!).singletonWord<(rawFrame00Block3644[0]!).singletonWord
            have hs : rawFrame00Block3643.size=256 := beq_iff_eq.mp rawFrame00Block3643_size_checked
            have hh := of_decide_eq_true rawFrame00Block3644_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3644[255]!).singletonWord<(rawFrame00Block3645[0]!).singletonWord
            have hs : rawFrame00Block3644.size=256 := beq_iff_eq.mp rawFrame00Block3644_size_checked
            have hh := of_decide_eq_true rawFrame00Block3645_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3645[255]!).singletonWord<(rawFrame00Block3646[0]!).singletonWord
            have hs : rawFrame00Block3645.size=256 := beq_iff_eq.mp rawFrame00Block3645_size_checked
            have hh := of_decide_eq_true rawFrame00Block3646_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3646[255]!).singletonWord<(rawFrame00Block3647[0]!).singletonWord
            have hs : rawFrame00Block3646.size=256 := beq_iff_eq.mp rawFrame00Block3646_size_checked
            have hh := of_decide_eq_true rawFrame00Block3647_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00113_checked
#print axioms RawPart00113_size
#print axioms RawPart00113_boundary

end TanukiP62.RawSyndromeCover.CertificateData
