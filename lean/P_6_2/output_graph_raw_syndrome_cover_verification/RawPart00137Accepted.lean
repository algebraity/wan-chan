import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00137Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part137Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part136Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00137_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00137Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4384=true
              exact rawFrame00Block4384_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4385=true
              exact rawFrame00Block4385_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4386=true
              exact rawFrame00Block4386_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4387=true
              exact rawFrame00Block4387_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4388=true
              exact rawFrame00Block4388_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4389=true
              exact rawFrame00Block4389_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4390=true
              exact rawFrame00Block4390_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4391=true
              exact rawFrame00Block4391_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4392=true
              exact rawFrame00Block4392_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4393=true
              exact rawFrame00Block4393_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4394=true
              exact rawFrame00Block4394_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4395=true
              exact rawFrame00Block4395_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4396=true
              exact rawFrame00Block4396_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4397=true
              exact rawFrame00Block4397_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4398=true
              exact rawFrame00Block4398_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4399=true
              exact rawFrame00Block4399_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4400=true
              exact rawFrame00Block4400_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4401=true
              exact rawFrame00Block4401_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4402=true
              exact rawFrame00Block4402_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4403=true
              exact rawFrame00Block4403_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4404=true
              exact rawFrame00Block4404_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4405=true
              exact rawFrame00Block4405_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4406=true
              exact rawFrame00Block4406_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4407=true
              exact rawFrame00Block4407_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4408=true
              exact rawFrame00Block4408_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4409=true
              exact rawFrame00Block4409_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4410=true
              exact rawFrame00Block4410_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4411=true
              exact rawFrame00Block4411_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4412=true
              exact rawFrame00Block4412_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4413=true
              exact rawFrame00Block4413_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4414=true
              exact rawFrame00Block4414_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4415=true
              exact rawFrame00Block4415_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00137Lookup b)=true
    rw [show rawPart00137Lookup b=#[] by simp only [rawPart00137Lookup,if_neg hc]]
    rfl

theorem RawPart00137_size (b : Nat) (hb : b<32) : (rawPart00137Lookup b).size=min 256 (1562275-256*(4384+b)) := by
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
              change rawFrame00Block4384.size=min 256 (1562275-256*(4384+0))
              have he : min 256 (1562275-256*(4384+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4384_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4385.size=min 256 (1562275-256*(4384+1))
              have he : min 256 (1562275-256*(4384+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4385_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4386.size=min 256 (1562275-256*(4384+2))
              have he : min 256 (1562275-256*(4384+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4386_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4387.size=min 256 (1562275-256*(4384+3))
              have he : min 256 (1562275-256*(4384+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4387_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4388.size=min 256 (1562275-256*(4384+4))
              have he : min 256 (1562275-256*(4384+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4388_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4389.size=min 256 (1562275-256*(4384+5))
              have he : min 256 (1562275-256*(4384+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4389_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4390.size=min 256 (1562275-256*(4384+6))
              have he : min 256 (1562275-256*(4384+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4390_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4391.size=min 256 (1562275-256*(4384+7))
              have he : min 256 (1562275-256*(4384+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4391_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4392.size=min 256 (1562275-256*(4384+8))
              have he : min 256 (1562275-256*(4384+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4392_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4393.size=min 256 (1562275-256*(4384+9))
              have he : min 256 (1562275-256*(4384+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4393_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4394.size=min 256 (1562275-256*(4384+10))
              have he : min 256 (1562275-256*(4384+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4394_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4395.size=min 256 (1562275-256*(4384+11))
              have he : min 256 (1562275-256*(4384+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4395_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4396.size=min 256 (1562275-256*(4384+12))
              have he : min 256 (1562275-256*(4384+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4396_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4397.size=min 256 (1562275-256*(4384+13))
              have he : min 256 (1562275-256*(4384+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4397_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4398.size=min 256 (1562275-256*(4384+14))
              have he : min 256 (1562275-256*(4384+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4398_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4399.size=min 256 (1562275-256*(4384+15))
              have he : min 256 (1562275-256*(4384+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4399_size_checked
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
              change rawFrame00Block4400.size=min 256 (1562275-256*(4384+16))
              have he : min 256 (1562275-256*(4384+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4400_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4401.size=min 256 (1562275-256*(4384+17))
              have he : min 256 (1562275-256*(4384+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4401_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4402.size=min 256 (1562275-256*(4384+18))
              have he : min 256 (1562275-256*(4384+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4402_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4403.size=min 256 (1562275-256*(4384+19))
              have he : min 256 (1562275-256*(4384+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4403_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4404.size=min 256 (1562275-256*(4384+20))
              have he : min 256 (1562275-256*(4384+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4404_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4405.size=min 256 (1562275-256*(4384+21))
              have he : min 256 (1562275-256*(4384+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4405_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4406.size=min 256 (1562275-256*(4384+22))
              have he : min 256 (1562275-256*(4384+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4406_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4407.size=min 256 (1562275-256*(4384+23))
              have he : min 256 (1562275-256*(4384+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4407_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4408.size=min 256 (1562275-256*(4384+24))
              have he : min 256 (1562275-256*(4384+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4408_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4409.size=min 256 (1562275-256*(4384+25))
              have he : min 256 (1562275-256*(4384+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4409_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4410.size=min 256 (1562275-256*(4384+26))
              have he : min 256 (1562275-256*(4384+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4410_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4411.size=min 256 (1562275-256*(4384+27))
              have he : min 256 (1562275-256*(4384+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4411_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4412.size=min 256 (1562275-256*(4384+28))
              have he : min 256 (1562275-256*(4384+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4412_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4413.size=min 256 (1562275-256*(4384+29))
              have he : min 256 (1562275-256*(4384+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4413_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4414.size=min 256 (1562275-256*(4384+30))
              have he : min 256 (1562275-256*(4384+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4414_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4415.size=min 256 (1562275-256*(4384+31))
              have he : min 256 (1562275-256*(4384+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4415_size_checked
  ·
    have he : 1562275≤256*(4384+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00137Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00137_boundary (b : Nat) (hb : b<32) (hpos : 0<4384+b) (hactive : 256*(4384+b)<1562275) :
    ((if b=0 then rawPart00137Previous else rawPart00137Lookup (b-1))[255]!).singletonWord <
      ((rawPart00137Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4383[255]!).singletonWord<(rawFrame00Block4384[0]!).singletonWord
            have hs : rawFrame00Block4383.size=256 := beq_iff_eq.mp rawFrame00Block4383_size_checked
            have hh := of_decide_eq_true rawFrame00Block4384_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4384[255]!).singletonWord<(rawFrame00Block4385[0]!).singletonWord
            have hs : rawFrame00Block4384.size=256 := beq_iff_eq.mp rawFrame00Block4384_size_checked
            have hh := of_decide_eq_true rawFrame00Block4385_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4385[255]!).singletonWord<(rawFrame00Block4386[0]!).singletonWord
            have hs : rawFrame00Block4385.size=256 := beq_iff_eq.mp rawFrame00Block4385_size_checked
            have hh := of_decide_eq_true rawFrame00Block4386_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4386[255]!).singletonWord<(rawFrame00Block4387[0]!).singletonWord
            have hs : rawFrame00Block4386.size=256 := beq_iff_eq.mp rawFrame00Block4386_size_checked
            have hh := of_decide_eq_true rawFrame00Block4387_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4387[255]!).singletonWord<(rawFrame00Block4388[0]!).singletonWord
            have hs : rawFrame00Block4387.size=256 := beq_iff_eq.mp rawFrame00Block4387_size_checked
            have hh := of_decide_eq_true rawFrame00Block4388_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4388[255]!).singletonWord<(rawFrame00Block4389[0]!).singletonWord
            have hs : rawFrame00Block4388.size=256 := beq_iff_eq.mp rawFrame00Block4388_size_checked
            have hh := of_decide_eq_true rawFrame00Block4389_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4389[255]!).singletonWord<(rawFrame00Block4390[0]!).singletonWord
            have hs : rawFrame00Block4389.size=256 := beq_iff_eq.mp rawFrame00Block4389_size_checked
            have hh := of_decide_eq_true rawFrame00Block4390_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4390[255]!).singletonWord<(rawFrame00Block4391[0]!).singletonWord
            have hs : rawFrame00Block4390.size=256 := beq_iff_eq.mp rawFrame00Block4390_size_checked
            have hh := of_decide_eq_true rawFrame00Block4391_boundary_checked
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
            change (rawFrame00Block4391[255]!).singletonWord<(rawFrame00Block4392[0]!).singletonWord
            have hs : rawFrame00Block4391.size=256 := beq_iff_eq.mp rawFrame00Block4391_size_checked
            have hh := of_decide_eq_true rawFrame00Block4392_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4392[255]!).singletonWord<(rawFrame00Block4393[0]!).singletonWord
            have hs : rawFrame00Block4392.size=256 := beq_iff_eq.mp rawFrame00Block4392_size_checked
            have hh := of_decide_eq_true rawFrame00Block4393_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4393[255]!).singletonWord<(rawFrame00Block4394[0]!).singletonWord
            have hs : rawFrame00Block4393.size=256 := beq_iff_eq.mp rawFrame00Block4393_size_checked
            have hh := of_decide_eq_true rawFrame00Block4394_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4394[255]!).singletonWord<(rawFrame00Block4395[0]!).singletonWord
            have hs : rawFrame00Block4394.size=256 := beq_iff_eq.mp rawFrame00Block4394_size_checked
            have hh := of_decide_eq_true rawFrame00Block4395_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4395[255]!).singletonWord<(rawFrame00Block4396[0]!).singletonWord
            have hs : rawFrame00Block4395.size=256 := beq_iff_eq.mp rawFrame00Block4395_size_checked
            have hh := of_decide_eq_true rawFrame00Block4396_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4396[255]!).singletonWord<(rawFrame00Block4397[0]!).singletonWord
            have hs : rawFrame00Block4396.size=256 := beq_iff_eq.mp rawFrame00Block4396_size_checked
            have hh := of_decide_eq_true rawFrame00Block4397_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4397[255]!).singletonWord<(rawFrame00Block4398[0]!).singletonWord
            have hs : rawFrame00Block4397.size=256 := beq_iff_eq.mp rawFrame00Block4397_size_checked
            have hh := of_decide_eq_true rawFrame00Block4398_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4398[255]!).singletonWord<(rawFrame00Block4399[0]!).singletonWord
            have hs : rawFrame00Block4398.size=256 := beq_iff_eq.mp rawFrame00Block4398_size_checked
            have hh := of_decide_eq_true rawFrame00Block4399_boundary_checked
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
            change (rawFrame00Block4399[255]!).singletonWord<(rawFrame00Block4400[0]!).singletonWord
            have hs : rawFrame00Block4399.size=256 := beq_iff_eq.mp rawFrame00Block4399_size_checked
            have hh := of_decide_eq_true rawFrame00Block4400_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4400[255]!).singletonWord<(rawFrame00Block4401[0]!).singletonWord
            have hs : rawFrame00Block4400.size=256 := beq_iff_eq.mp rawFrame00Block4400_size_checked
            have hh := of_decide_eq_true rawFrame00Block4401_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4401[255]!).singletonWord<(rawFrame00Block4402[0]!).singletonWord
            have hs : rawFrame00Block4401.size=256 := beq_iff_eq.mp rawFrame00Block4401_size_checked
            have hh := of_decide_eq_true rawFrame00Block4402_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4402[255]!).singletonWord<(rawFrame00Block4403[0]!).singletonWord
            have hs : rawFrame00Block4402.size=256 := beq_iff_eq.mp rawFrame00Block4402_size_checked
            have hh := of_decide_eq_true rawFrame00Block4403_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4403[255]!).singletonWord<(rawFrame00Block4404[0]!).singletonWord
            have hs : rawFrame00Block4403.size=256 := beq_iff_eq.mp rawFrame00Block4403_size_checked
            have hh := of_decide_eq_true rawFrame00Block4404_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4404[255]!).singletonWord<(rawFrame00Block4405[0]!).singletonWord
            have hs : rawFrame00Block4404.size=256 := beq_iff_eq.mp rawFrame00Block4404_size_checked
            have hh := of_decide_eq_true rawFrame00Block4405_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4405[255]!).singletonWord<(rawFrame00Block4406[0]!).singletonWord
            have hs : rawFrame00Block4405.size=256 := beq_iff_eq.mp rawFrame00Block4405_size_checked
            have hh := of_decide_eq_true rawFrame00Block4406_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4406[255]!).singletonWord<(rawFrame00Block4407[0]!).singletonWord
            have hs : rawFrame00Block4406.size=256 := beq_iff_eq.mp rawFrame00Block4406_size_checked
            have hh := of_decide_eq_true rawFrame00Block4407_boundary_checked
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
            change (rawFrame00Block4407[255]!).singletonWord<(rawFrame00Block4408[0]!).singletonWord
            have hs : rawFrame00Block4407.size=256 := beq_iff_eq.mp rawFrame00Block4407_size_checked
            have hh := of_decide_eq_true rawFrame00Block4408_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4408[255]!).singletonWord<(rawFrame00Block4409[0]!).singletonWord
            have hs : rawFrame00Block4408.size=256 := beq_iff_eq.mp rawFrame00Block4408_size_checked
            have hh := of_decide_eq_true rawFrame00Block4409_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4409[255]!).singletonWord<(rawFrame00Block4410[0]!).singletonWord
            have hs : rawFrame00Block4409.size=256 := beq_iff_eq.mp rawFrame00Block4409_size_checked
            have hh := of_decide_eq_true rawFrame00Block4410_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4410[255]!).singletonWord<(rawFrame00Block4411[0]!).singletonWord
            have hs : rawFrame00Block4410.size=256 := beq_iff_eq.mp rawFrame00Block4410_size_checked
            have hh := of_decide_eq_true rawFrame00Block4411_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4411[255]!).singletonWord<(rawFrame00Block4412[0]!).singletonWord
            have hs : rawFrame00Block4411.size=256 := beq_iff_eq.mp rawFrame00Block4411_size_checked
            have hh := of_decide_eq_true rawFrame00Block4412_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4412[255]!).singletonWord<(rawFrame00Block4413[0]!).singletonWord
            have hs : rawFrame00Block4412.size=256 := beq_iff_eq.mp rawFrame00Block4412_size_checked
            have hh := of_decide_eq_true rawFrame00Block4413_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4413[255]!).singletonWord<(rawFrame00Block4414[0]!).singletonWord
            have hs : rawFrame00Block4413.size=256 := beq_iff_eq.mp rawFrame00Block4413_size_checked
            have hh := of_decide_eq_true rawFrame00Block4414_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4414[255]!).singletonWord<(rawFrame00Block4415[0]!).singletonWord
            have hs : rawFrame00Block4414.size=256 := beq_iff_eq.mp rawFrame00Block4414_size_checked
            have hh := of_decide_eq_true rawFrame00Block4415_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00137_checked
#print axioms RawPart00137_size
#print axioms RawPart00137_boundary

end TanukiP62.RawSyndromeCover.CertificateData
