import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00012Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part012Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part011Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00012_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00012Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0384=true
              exact rawFrame00Block0384_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0385=true
              exact rawFrame00Block0385_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0386=true
              exact rawFrame00Block0386_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0387=true
              exact rawFrame00Block0387_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0388=true
              exact rawFrame00Block0388_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0389=true
              exact rawFrame00Block0389_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0390=true
              exact rawFrame00Block0390_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0391=true
              exact rawFrame00Block0391_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0392=true
              exact rawFrame00Block0392_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0393=true
              exact rawFrame00Block0393_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0394=true
              exact rawFrame00Block0394_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0395=true
              exact rawFrame00Block0395_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0396=true
              exact rawFrame00Block0396_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0397=true
              exact rawFrame00Block0397_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0398=true
              exact rawFrame00Block0398_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0399=true
              exact rawFrame00Block0399_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0400=true
              exact rawFrame00Block0400_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0401=true
              exact rawFrame00Block0401_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0402=true
              exact rawFrame00Block0402_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0403=true
              exact rawFrame00Block0403_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0404=true
              exact rawFrame00Block0404_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0405=true
              exact rawFrame00Block0405_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0406=true
              exact rawFrame00Block0406_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0407=true
              exact rawFrame00Block0407_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0408=true
              exact rawFrame00Block0408_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0409=true
              exact rawFrame00Block0409_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0410=true
              exact rawFrame00Block0410_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0411=true
              exact rawFrame00Block0411_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0412=true
              exact rawFrame00Block0412_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0413=true
              exact rawFrame00Block0413_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0414=true
              exact rawFrame00Block0414_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0415=true
              exact rawFrame00Block0415_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00012Lookup b)=true
    rw [show rawPart00012Lookup b=#[] by simp only [rawPart00012Lookup,if_neg hc]]
    rfl

theorem RawPart00012_size (b : Nat) (hb : b<32) : (rawPart00012Lookup b).size=min 256 (1562275-256*(384+b)) := by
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
              change rawFrame00Block0384.size=min 256 (1562275-256*(384+0))
              have he : min 256 (1562275-256*(384+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0384_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0385.size=min 256 (1562275-256*(384+1))
              have he : min 256 (1562275-256*(384+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0385_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0386.size=min 256 (1562275-256*(384+2))
              have he : min 256 (1562275-256*(384+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0386_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0387.size=min 256 (1562275-256*(384+3))
              have he : min 256 (1562275-256*(384+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0387_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0388.size=min 256 (1562275-256*(384+4))
              have he : min 256 (1562275-256*(384+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0388_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0389.size=min 256 (1562275-256*(384+5))
              have he : min 256 (1562275-256*(384+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0389_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0390.size=min 256 (1562275-256*(384+6))
              have he : min 256 (1562275-256*(384+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0390_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0391.size=min 256 (1562275-256*(384+7))
              have he : min 256 (1562275-256*(384+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0391_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0392.size=min 256 (1562275-256*(384+8))
              have he : min 256 (1562275-256*(384+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0392_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0393.size=min 256 (1562275-256*(384+9))
              have he : min 256 (1562275-256*(384+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0393_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0394.size=min 256 (1562275-256*(384+10))
              have he : min 256 (1562275-256*(384+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0394_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0395.size=min 256 (1562275-256*(384+11))
              have he : min 256 (1562275-256*(384+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0395_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0396.size=min 256 (1562275-256*(384+12))
              have he : min 256 (1562275-256*(384+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0396_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0397.size=min 256 (1562275-256*(384+13))
              have he : min 256 (1562275-256*(384+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0397_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0398.size=min 256 (1562275-256*(384+14))
              have he : min 256 (1562275-256*(384+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0398_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0399.size=min 256 (1562275-256*(384+15))
              have he : min 256 (1562275-256*(384+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0399_size_checked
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
              change rawFrame00Block0400.size=min 256 (1562275-256*(384+16))
              have he : min 256 (1562275-256*(384+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0400_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0401.size=min 256 (1562275-256*(384+17))
              have he : min 256 (1562275-256*(384+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0401_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0402.size=min 256 (1562275-256*(384+18))
              have he : min 256 (1562275-256*(384+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0402_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0403.size=min 256 (1562275-256*(384+19))
              have he : min 256 (1562275-256*(384+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0403_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0404.size=min 256 (1562275-256*(384+20))
              have he : min 256 (1562275-256*(384+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0404_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0405.size=min 256 (1562275-256*(384+21))
              have he : min 256 (1562275-256*(384+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0405_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0406.size=min 256 (1562275-256*(384+22))
              have he : min 256 (1562275-256*(384+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0406_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0407.size=min 256 (1562275-256*(384+23))
              have he : min 256 (1562275-256*(384+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0407_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0408.size=min 256 (1562275-256*(384+24))
              have he : min 256 (1562275-256*(384+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0408_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0409.size=min 256 (1562275-256*(384+25))
              have he : min 256 (1562275-256*(384+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0409_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0410.size=min 256 (1562275-256*(384+26))
              have he : min 256 (1562275-256*(384+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0410_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0411.size=min 256 (1562275-256*(384+27))
              have he : min 256 (1562275-256*(384+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0411_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0412.size=min 256 (1562275-256*(384+28))
              have he : min 256 (1562275-256*(384+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0412_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0413.size=min 256 (1562275-256*(384+29))
              have he : min 256 (1562275-256*(384+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0413_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0414.size=min 256 (1562275-256*(384+30))
              have he : min 256 (1562275-256*(384+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0414_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0415.size=min 256 (1562275-256*(384+31))
              have he : min 256 (1562275-256*(384+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0415_size_checked
  ·
    have he : 1562275≤256*(384+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00012Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00012_boundary (b : Nat) (hb : b<32) (hpos : 0<384+b) (hactive : 256*(384+b)<1562275) :
    ((if b=0 then rawPart00012Previous else rawPart00012Lookup (b-1))[255]!).singletonWord <
      ((rawPart00012Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0383[255]!).singletonWord<(rawFrame00Block0384[0]!).singletonWord
            have hs : rawFrame00Block0383.size=256 := beq_iff_eq.mp rawFrame00Block0383_size_checked
            have hh := of_decide_eq_true rawFrame00Block0384_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0384[255]!).singletonWord<(rawFrame00Block0385[0]!).singletonWord
            have hs : rawFrame00Block0384.size=256 := beq_iff_eq.mp rawFrame00Block0384_size_checked
            have hh := of_decide_eq_true rawFrame00Block0385_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0385[255]!).singletonWord<(rawFrame00Block0386[0]!).singletonWord
            have hs : rawFrame00Block0385.size=256 := beq_iff_eq.mp rawFrame00Block0385_size_checked
            have hh := of_decide_eq_true rawFrame00Block0386_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0386[255]!).singletonWord<(rawFrame00Block0387[0]!).singletonWord
            have hs : rawFrame00Block0386.size=256 := beq_iff_eq.mp rawFrame00Block0386_size_checked
            have hh := of_decide_eq_true rawFrame00Block0387_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0387[255]!).singletonWord<(rawFrame00Block0388[0]!).singletonWord
            have hs : rawFrame00Block0387.size=256 := beq_iff_eq.mp rawFrame00Block0387_size_checked
            have hh := of_decide_eq_true rawFrame00Block0388_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0388[255]!).singletonWord<(rawFrame00Block0389[0]!).singletonWord
            have hs : rawFrame00Block0388.size=256 := beq_iff_eq.mp rawFrame00Block0388_size_checked
            have hh := of_decide_eq_true rawFrame00Block0389_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0389[255]!).singletonWord<(rawFrame00Block0390[0]!).singletonWord
            have hs : rawFrame00Block0389.size=256 := beq_iff_eq.mp rawFrame00Block0389_size_checked
            have hh := of_decide_eq_true rawFrame00Block0390_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0390[255]!).singletonWord<(rawFrame00Block0391[0]!).singletonWord
            have hs : rawFrame00Block0390.size=256 := beq_iff_eq.mp rawFrame00Block0390_size_checked
            have hh := of_decide_eq_true rawFrame00Block0391_boundary_checked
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
            change (rawFrame00Block0391[255]!).singletonWord<(rawFrame00Block0392[0]!).singletonWord
            have hs : rawFrame00Block0391.size=256 := beq_iff_eq.mp rawFrame00Block0391_size_checked
            have hh := of_decide_eq_true rawFrame00Block0392_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0392[255]!).singletonWord<(rawFrame00Block0393[0]!).singletonWord
            have hs : rawFrame00Block0392.size=256 := beq_iff_eq.mp rawFrame00Block0392_size_checked
            have hh := of_decide_eq_true rawFrame00Block0393_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0393[255]!).singletonWord<(rawFrame00Block0394[0]!).singletonWord
            have hs : rawFrame00Block0393.size=256 := beq_iff_eq.mp rawFrame00Block0393_size_checked
            have hh := of_decide_eq_true rawFrame00Block0394_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0394[255]!).singletonWord<(rawFrame00Block0395[0]!).singletonWord
            have hs : rawFrame00Block0394.size=256 := beq_iff_eq.mp rawFrame00Block0394_size_checked
            have hh := of_decide_eq_true rawFrame00Block0395_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0395[255]!).singletonWord<(rawFrame00Block0396[0]!).singletonWord
            have hs : rawFrame00Block0395.size=256 := beq_iff_eq.mp rawFrame00Block0395_size_checked
            have hh := of_decide_eq_true rawFrame00Block0396_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0396[255]!).singletonWord<(rawFrame00Block0397[0]!).singletonWord
            have hs : rawFrame00Block0396.size=256 := beq_iff_eq.mp rawFrame00Block0396_size_checked
            have hh := of_decide_eq_true rawFrame00Block0397_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0397[255]!).singletonWord<(rawFrame00Block0398[0]!).singletonWord
            have hs : rawFrame00Block0397.size=256 := beq_iff_eq.mp rawFrame00Block0397_size_checked
            have hh := of_decide_eq_true rawFrame00Block0398_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0398[255]!).singletonWord<(rawFrame00Block0399[0]!).singletonWord
            have hs : rawFrame00Block0398.size=256 := beq_iff_eq.mp rawFrame00Block0398_size_checked
            have hh := of_decide_eq_true rawFrame00Block0399_boundary_checked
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
            change (rawFrame00Block0399[255]!).singletonWord<(rawFrame00Block0400[0]!).singletonWord
            have hs : rawFrame00Block0399.size=256 := beq_iff_eq.mp rawFrame00Block0399_size_checked
            have hh := of_decide_eq_true rawFrame00Block0400_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0400[255]!).singletonWord<(rawFrame00Block0401[0]!).singletonWord
            have hs : rawFrame00Block0400.size=256 := beq_iff_eq.mp rawFrame00Block0400_size_checked
            have hh := of_decide_eq_true rawFrame00Block0401_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0401[255]!).singletonWord<(rawFrame00Block0402[0]!).singletonWord
            have hs : rawFrame00Block0401.size=256 := beq_iff_eq.mp rawFrame00Block0401_size_checked
            have hh := of_decide_eq_true rawFrame00Block0402_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0402[255]!).singletonWord<(rawFrame00Block0403[0]!).singletonWord
            have hs : rawFrame00Block0402.size=256 := beq_iff_eq.mp rawFrame00Block0402_size_checked
            have hh := of_decide_eq_true rawFrame00Block0403_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0403[255]!).singletonWord<(rawFrame00Block0404[0]!).singletonWord
            have hs : rawFrame00Block0403.size=256 := beq_iff_eq.mp rawFrame00Block0403_size_checked
            have hh := of_decide_eq_true rawFrame00Block0404_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0404[255]!).singletonWord<(rawFrame00Block0405[0]!).singletonWord
            have hs : rawFrame00Block0404.size=256 := beq_iff_eq.mp rawFrame00Block0404_size_checked
            have hh := of_decide_eq_true rawFrame00Block0405_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0405[255]!).singletonWord<(rawFrame00Block0406[0]!).singletonWord
            have hs : rawFrame00Block0405.size=256 := beq_iff_eq.mp rawFrame00Block0405_size_checked
            have hh := of_decide_eq_true rawFrame00Block0406_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0406[255]!).singletonWord<(rawFrame00Block0407[0]!).singletonWord
            have hs : rawFrame00Block0406.size=256 := beq_iff_eq.mp rawFrame00Block0406_size_checked
            have hh := of_decide_eq_true rawFrame00Block0407_boundary_checked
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
            change (rawFrame00Block0407[255]!).singletonWord<(rawFrame00Block0408[0]!).singletonWord
            have hs : rawFrame00Block0407.size=256 := beq_iff_eq.mp rawFrame00Block0407_size_checked
            have hh := of_decide_eq_true rawFrame00Block0408_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0408[255]!).singletonWord<(rawFrame00Block0409[0]!).singletonWord
            have hs : rawFrame00Block0408.size=256 := beq_iff_eq.mp rawFrame00Block0408_size_checked
            have hh := of_decide_eq_true rawFrame00Block0409_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0409[255]!).singletonWord<(rawFrame00Block0410[0]!).singletonWord
            have hs : rawFrame00Block0409.size=256 := beq_iff_eq.mp rawFrame00Block0409_size_checked
            have hh := of_decide_eq_true rawFrame00Block0410_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0410[255]!).singletonWord<(rawFrame00Block0411[0]!).singletonWord
            have hs : rawFrame00Block0410.size=256 := beq_iff_eq.mp rawFrame00Block0410_size_checked
            have hh := of_decide_eq_true rawFrame00Block0411_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0411[255]!).singletonWord<(rawFrame00Block0412[0]!).singletonWord
            have hs : rawFrame00Block0411.size=256 := beq_iff_eq.mp rawFrame00Block0411_size_checked
            have hh := of_decide_eq_true rawFrame00Block0412_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0412[255]!).singletonWord<(rawFrame00Block0413[0]!).singletonWord
            have hs : rawFrame00Block0412.size=256 := beq_iff_eq.mp rawFrame00Block0412_size_checked
            have hh := of_decide_eq_true rawFrame00Block0413_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0413[255]!).singletonWord<(rawFrame00Block0414[0]!).singletonWord
            have hs : rawFrame00Block0413.size=256 := beq_iff_eq.mp rawFrame00Block0413_size_checked
            have hh := of_decide_eq_true rawFrame00Block0414_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0414[255]!).singletonWord<(rawFrame00Block0415[0]!).singletonWord
            have hs : rawFrame00Block0414.size=256 := beq_iff_eq.mp rawFrame00Block0414_size_checked
            have hh := of_decide_eq_true rawFrame00Block0415_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00012_checked
#print axioms RawPart00012_size
#print axioms RawPart00012_boundary

end TanukiP62.RawSyndromeCover.CertificateData
