import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00117Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part117Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part116Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00117_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00117Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3744=true
              exact rawFrame00Block3744_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3745=true
              exact rawFrame00Block3745_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3746=true
              exact rawFrame00Block3746_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3747=true
              exact rawFrame00Block3747_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3748=true
              exact rawFrame00Block3748_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3749=true
              exact rawFrame00Block3749_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3750=true
              exact rawFrame00Block3750_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3751=true
              exact rawFrame00Block3751_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3752=true
              exact rawFrame00Block3752_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3753=true
              exact rawFrame00Block3753_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3754=true
              exact rawFrame00Block3754_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3755=true
              exact rawFrame00Block3755_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3756=true
              exact rawFrame00Block3756_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3757=true
              exact rawFrame00Block3757_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3758=true
              exact rawFrame00Block3758_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3759=true
              exact rawFrame00Block3759_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3760=true
              exact rawFrame00Block3760_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3761=true
              exact rawFrame00Block3761_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3762=true
              exact rawFrame00Block3762_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3763=true
              exact rawFrame00Block3763_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3764=true
              exact rawFrame00Block3764_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3765=true
              exact rawFrame00Block3765_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3766=true
              exact rawFrame00Block3766_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3767=true
              exact rawFrame00Block3767_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3768=true
              exact rawFrame00Block3768_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3769=true
              exact rawFrame00Block3769_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3770=true
              exact rawFrame00Block3770_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3771=true
              exact rawFrame00Block3771_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3772=true
              exact rawFrame00Block3772_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3773=true
              exact rawFrame00Block3773_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3774=true
              exact rawFrame00Block3774_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3775=true
              exact rawFrame00Block3775_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00117Lookup b)=true
    rw [show rawPart00117Lookup b=#[] by simp only [rawPart00117Lookup,if_neg hc]]
    rfl

theorem RawPart00117_size (b : Nat) (hb : b<32) : (rawPart00117Lookup b).size=min 256 (1562275-256*(3744+b)) := by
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
              change rawFrame00Block3744.size=min 256 (1562275-256*(3744+0))
              have he : min 256 (1562275-256*(3744+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3744_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3745.size=min 256 (1562275-256*(3744+1))
              have he : min 256 (1562275-256*(3744+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3745_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3746.size=min 256 (1562275-256*(3744+2))
              have he : min 256 (1562275-256*(3744+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3746_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3747.size=min 256 (1562275-256*(3744+3))
              have he : min 256 (1562275-256*(3744+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3747_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3748.size=min 256 (1562275-256*(3744+4))
              have he : min 256 (1562275-256*(3744+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3748_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3749.size=min 256 (1562275-256*(3744+5))
              have he : min 256 (1562275-256*(3744+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3749_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3750.size=min 256 (1562275-256*(3744+6))
              have he : min 256 (1562275-256*(3744+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3750_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3751.size=min 256 (1562275-256*(3744+7))
              have he : min 256 (1562275-256*(3744+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3751_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3752.size=min 256 (1562275-256*(3744+8))
              have he : min 256 (1562275-256*(3744+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3752_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3753.size=min 256 (1562275-256*(3744+9))
              have he : min 256 (1562275-256*(3744+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3753_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3754.size=min 256 (1562275-256*(3744+10))
              have he : min 256 (1562275-256*(3744+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3754_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3755.size=min 256 (1562275-256*(3744+11))
              have he : min 256 (1562275-256*(3744+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3755_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3756.size=min 256 (1562275-256*(3744+12))
              have he : min 256 (1562275-256*(3744+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3756_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3757.size=min 256 (1562275-256*(3744+13))
              have he : min 256 (1562275-256*(3744+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3757_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3758.size=min 256 (1562275-256*(3744+14))
              have he : min 256 (1562275-256*(3744+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3758_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3759.size=min 256 (1562275-256*(3744+15))
              have he : min 256 (1562275-256*(3744+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3759_size_checked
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
              change rawFrame00Block3760.size=min 256 (1562275-256*(3744+16))
              have he : min 256 (1562275-256*(3744+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3760_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3761.size=min 256 (1562275-256*(3744+17))
              have he : min 256 (1562275-256*(3744+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3761_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3762.size=min 256 (1562275-256*(3744+18))
              have he : min 256 (1562275-256*(3744+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3762_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3763.size=min 256 (1562275-256*(3744+19))
              have he : min 256 (1562275-256*(3744+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3763_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3764.size=min 256 (1562275-256*(3744+20))
              have he : min 256 (1562275-256*(3744+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3764_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3765.size=min 256 (1562275-256*(3744+21))
              have he : min 256 (1562275-256*(3744+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3765_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3766.size=min 256 (1562275-256*(3744+22))
              have he : min 256 (1562275-256*(3744+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3766_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3767.size=min 256 (1562275-256*(3744+23))
              have he : min 256 (1562275-256*(3744+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3767_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3768.size=min 256 (1562275-256*(3744+24))
              have he : min 256 (1562275-256*(3744+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3768_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3769.size=min 256 (1562275-256*(3744+25))
              have he : min 256 (1562275-256*(3744+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3769_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3770.size=min 256 (1562275-256*(3744+26))
              have he : min 256 (1562275-256*(3744+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3770_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3771.size=min 256 (1562275-256*(3744+27))
              have he : min 256 (1562275-256*(3744+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3771_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3772.size=min 256 (1562275-256*(3744+28))
              have he : min 256 (1562275-256*(3744+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3772_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3773.size=min 256 (1562275-256*(3744+29))
              have he : min 256 (1562275-256*(3744+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3773_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3774.size=min 256 (1562275-256*(3744+30))
              have he : min 256 (1562275-256*(3744+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3774_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3775.size=min 256 (1562275-256*(3744+31))
              have he : min 256 (1562275-256*(3744+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3775_size_checked
  ·
    have he : 1562275≤256*(3744+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00117Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00117_boundary (b : Nat) (hb : b<32) (hpos : 0<3744+b) (hactive : 256*(3744+b)<1562275) :
    ((if b=0 then rawPart00117Previous else rawPart00117Lookup (b-1))[255]!).singletonWord <
      ((rawPart00117Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3743[255]!).singletonWord<(rawFrame00Block3744[0]!).singletonWord
            have hs : rawFrame00Block3743.size=256 := beq_iff_eq.mp rawFrame00Block3743_size_checked
            have hh := of_decide_eq_true rawFrame00Block3744_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3744[255]!).singletonWord<(rawFrame00Block3745[0]!).singletonWord
            have hs : rawFrame00Block3744.size=256 := beq_iff_eq.mp rawFrame00Block3744_size_checked
            have hh := of_decide_eq_true rawFrame00Block3745_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3745[255]!).singletonWord<(rawFrame00Block3746[0]!).singletonWord
            have hs : rawFrame00Block3745.size=256 := beq_iff_eq.mp rawFrame00Block3745_size_checked
            have hh := of_decide_eq_true rawFrame00Block3746_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3746[255]!).singletonWord<(rawFrame00Block3747[0]!).singletonWord
            have hs : rawFrame00Block3746.size=256 := beq_iff_eq.mp rawFrame00Block3746_size_checked
            have hh := of_decide_eq_true rawFrame00Block3747_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3747[255]!).singletonWord<(rawFrame00Block3748[0]!).singletonWord
            have hs : rawFrame00Block3747.size=256 := beq_iff_eq.mp rawFrame00Block3747_size_checked
            have hh := of_decide_eq_true rawFrame00Block3748_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3748[255]!).singletonWord<(rawFrame00Block3749[0]!).singletonWord
            have hs : rawFrame00Block3748.size=256 := beq_iff_eq.mp rawFrame00Block3748_size_checked
            have hh := of_decide_eq_true rawFrame00Block3749_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3749[255]!).singletonWord<(rawFrame00Block3750[0]!).singletonWord
            have hs : rawFrame00Block3749.size=256 := beq_iff_eq.mp rawFrame00Block3749_size_checked
            have hh := of_decide_eq_true rawFrame00Block3750_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3750[255]!).singletonWord<(rawFrame00Block3751[0]!).singletonWord
            have hs : rawFrame00Block3750.size=256 := beq_iff_eq.mp rawFrame00Block3750_size_checked
            have hh := of_decide_eq_true rawFrame00Block3751_boundary_checked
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
            change (rawFrame00Block3751[255]!).singletonWord<(rawFrame00Block3752[0]!).singletonWord
            have hs : rawFrame00Block3751.size=256 := beq_iff_eq.mp rawFrame00Block3751_size_checked
            have hh := of_decide_eq_true rawFrame00Block3752_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3752[255]!).singletonWord<(rawFrame00Block3753[0]!).singletonWord
            have hs : rawFrame00Block3752.size=256 := beq_iff_eq.mp rawFrame00Block3752_size_checked
            have hh := of_decide_eq_true rawFrame00Block3753_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3753[255]!).singletonWord<(rawFrame00Block3754[0]!).singletonWord
            have hs : rawFrame00Block3753.size=256 := beq_iff_eq.mp rawFrame00Block3753_size_checked
            have hh := of_decide_eq_true rawFrame00Block3754_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3754[255]!).singletonWord<(rawFrame00Block3755[0]!).singletonWord
            have hs : rawFrame00Block3754.size=256 := beq_iff_eq.mp rawFrame00Block3754_size_checked
            have hh := of_decide_eq_true rawFrame00Block3755_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3755[255]!).singletonWord<(rawFrame00Block3756[0]!).singletonWord
            have hs : rawFrame00Block3755.size=256 := beq_iff_eq.mp rawFrame00Block3755_size_checked
            have hh := of_decide_eq_true rawFrame00Block3756_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3756[255]!).singletonWord<(rawFrame00Block3757[0]!).singletonWord
            have hs : rawFrame00Block3756.size=256 := beq_iff_eq.mp rawFrame00Block3756_size_checked
            have hh := of_decide_eq_true rawFrame00Block3757_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3757[255]!).singletonWord<(rawFrame00Block3758[0]!).singletonWord
            have hs : rawFrame00Block3757.size=256 := beq_iff_eq.mp rawFrame00Block3757_size_checked
            have hh := of_decide_eq_true rawFrame00Block3758_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3758[255]!).singletonWord<(rawFrame00Block3759[0]!).singletonWord
            have hs : rawFrame00Block3758.size=256 := beq_iff_eq.mp rawFrame00Block3758_size_checked
            have hh := of_decide_eq_true rawFrame00Block3759_boundary_checked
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
            change (rawFrame00Block3759[255]!).singletonWord<(rawFrame00Block3760[0]!).singletonWord
            have hs : rawFrame00Block3759.size=256 := beq_iff_eq.mp rawFrame00Block3759_size_checked
            have hh := of_decide_eq_true rawFrame00Block3760_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3760[255]!).singletonWord<(rawFrame00Block3761[0]!).singletonWord
            have hs : rawFrame00Block3760.size=256 := beq_iff_eq.mp rawFrame00Block3760_size_checked
            have hh := of_decide_eq_true rawFrame00Block3761_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3761[255]!).singletonWord<(rawFrame00Block3762[0]!).singletonWord
            have hs : rawFrame00Block3761.size=256 := beq_iff_eq.mp rawFrame00Block3761_size_checked
            have hh := of_decide_eq_true rawFrame00Block3762_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3762[255]!).singletonWord<(rawFrame00Block3763[0]!).singletonWord
            have hs : rawFrame00Block3762.size=256 := beq_iff_eq.mp rawFrame00Block3762_size_checked
            have hh := of_decide_eq_true rawFrame00Block3763_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3763[255]!).singletonWord<(rawFrame00Block3764[0]!).singletonWord
            have hs : rawFrame00Block3763.size=256 := beq_iff_eq.mp rawFrame00Block3763_size_checked
            have hh := of_decide_eq_true rawFrame00Block3764_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3764[255]!).singletonWord<(rawFrame00Block3765[0]!).singletonWord
            have hs : rawFrame00Block3764.size=256 := beq_iff_eq.mp rawFrame00Block3764_size_checked
            have hh := of_decide_eq_true rawFrame00Block3765_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3765[255]!).singletonWord<(rawFrame00Block3766[0]!).singletonWord
            have hs : rawFrame00Block3765.size=256 := beq_iff_eq.mp rawFrame00Block3765_size_checked
            have hh := of_decide_eq_true rawFrame00Block3766_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3766[255]!).singletonWord<(rawFrame00Block3767[0]!).singletonWord
            have hs : rawFrame00Block3766.size=256 := beq_iff_eq.mp rawFrame00Block3766_size_checked
            have hh := of_decide_eq_true rawFrame00Block3767_boundary_checked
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
            change (rawFrame00Block3767[255]!).singletonWord<(rawFrame00Block3768[0]!).singletonWord
            have hs : rawFrame00Block3767.size=256 := beq_iff_eq.mp rawFrame00Block3767_size_checked
            have hh := of_decide_eq_true rawFrame00Block3768_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3768[255]!).singletonWord<(rawFrame00Block3769[0]!).singletonWord
            have hs : rawFrame00Block3768.size=256 := beq_iff_eq.mp rawFrame00Block3768_size_checked
            have hh := of_decide_eq_true rawFrame00Block3769_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3769[255]!).singletonWord<(rawFrame00Block3770[0]!).singletonWord
            have hs : rawFrame00Block3769.size=256 := beq_iff_eq.mp rawFrame00Block3769_size_checked
            have hh := of_decide_eq_true rawFrame00Block3770_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3770[255]!).singletonWord<(rawFrame00Block3771[0]!).singletonWord
            have hs : rawFrame00Block3770.size=256 := beq_iff_eq.mp rawFrame00Block3770_size_checked
            have hh := of_decide_eq_true rawFrame00Block3771_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3771[255]!).singletonWord<(rawFrame00Block3772[0]!).singletonWord
            have hs : rawFrame00Block3771.size=256 := beq_iff_eq.mp rawFrame00Block3771_size_checked
            have hh := of_decide_eq_true rawFrame00Block3772_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3772[255]!).singletonWord<(rawFrame00Block3773[0]!).singletonWord
            have hs : rawFrame00Block3772.size=256 := beq_iff_eq.mp rawFrame00Block3772_size_checked
            have hh := of_decide_eq_true rawFrame00Block3773_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3773[255]!).singletonWord<(rawFrame00Block3774[0]!).singletonWord
            have hs : rawFrame00Block3773.size=256 := beq_iff_eq.mp rawFrame00Block3773_size_checked
            have hh := of_decide_eq_true rawFrame00Block3774_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3774[255]!).singletonWord<(rawFrame00Block3775[0]!).singletonWord
            have hs : rawFrame00Block3774.size=256 := beq_iff_eq.mp rawFrame00Block3774_size_checked
            have hh := of_decide_eq_true rawFrame00Block3775_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00117_checked
#print axioms RawPart00117_size
#print axioms RawPart00117_boundary

end TanukiP62.RawSyndromeCover.CertificateData
