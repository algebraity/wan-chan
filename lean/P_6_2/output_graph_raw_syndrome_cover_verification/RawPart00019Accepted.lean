import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00019Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part019Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part018Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00019_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00019Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0608=true
              exact rawFrame00Block0608_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0609=true
              exact rawFrame00Block0609_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0610=true
              exact rawFrame00Block0610_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0611=true
              exact rawFrame00Block0611_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0612=true
              exact rawFrame00Block0612_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0613=true
              exact rawFrame00Block0613_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0614=true
              exact rawFrame00Block0614_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0615=true
              exact rawFrame00Block0615_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0616=true
              exact rawFrame00Block0616_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0617=true
              exact rawFrame00Block0617_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0618=true
              exact rawFrame00Block0618_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0619=true
              exact rawFrame00Block0619_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0620=true
              exact rawFrame00Block0620_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0621=true
              exact rawFrame00Block0621_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0622=true
              exact rawFrame00Block0622_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0623=true
              exact rawFrame00Block0623_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0624=true
              exact rawFrame00Block0624_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0625=true
              exact rawFrame00Block0625_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0626=true
              exact rawFrame00Block0626_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0627=true
              exact rawFrame00Block0627_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0628=true
              exact rawFrame00Block0628_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0629=true
              exact rawFrame00Block0629_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0630=true
              exact rawFrame00Block0630_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0631=true
              exact rawFrame00Block0631_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0632=true
              exact rawFrame00Block0632_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0633=true
              exact rawFrame00Block0633_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0634=true
              exact rawFrame00Block0634_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0635=true
              exact rawFrame00Block0635_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0636=true
              exact rawFrame00Block0636_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0637=true
              exact rawFrame00Block0637_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0638=true
              exact rawFrame00Block0638_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0639=true
              exact rawFrame00Block0639_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00019Lookup b)=true
    rw [show rawPart00019Lookup b=#[] by simp only [rawPart00019Lookup,if_neg hc]]
    rfl

theorem RawPart00019_size (b : Nat) (hb : b<32) : (rawPart00019Lookup b).size=min 256 (1562275-256*(608+b)) := by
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
              change rawFrame00Block0608.size=min 256 (1562275-256*(608+0))
              have he : min 256 (1562275-256*(608+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0608_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0609.size=min 256 (1562275-256*(608+1))
              have he : min 256 (1562275-256*(608+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0609_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0610.size=min 256 (1562275-256*(608+2))
              have he : min 256 (1562275-256*(608+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0610_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0611.size=min 256 (1562275-256*(608+3))
              have he : min 256 (1562275-256*(608+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0611_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0612.size=min 256 (1562275-256*(608+4))
              have he : min 256 (1562275-256*(608+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0612_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0613.size=min 256 (1562275-256*(608+5))
              have he : min 256 (1562275-256*(608+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0613_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0614.size=min 256 (1562275-256*(608+6))
              have he : min 256 (1562275-256*(608+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0614_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0615.size=min 256 (1562275-256*(608+7))
              have he : min 256 (1562275-256*(608+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0615_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0616.size=min 256 (1562275-256*(608+8))
              have he : min 256 (1562275-256*(608+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0616_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0617.size=min 256 (1562275-256*(608+9))
              have he : min 256 (1562275-256*(608+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0617_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0618.size=min 256 (1562275-256*(608+10))
              have he : min 256 (1562275-256*(608+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0618_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0619.size=min 256 (1562275-256*(608+11))
              have he : min 256 (1562275-256*(608+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0619_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0620.size=min 256 (1562275-256*(608+12))
              have he : min 256 (1562275-256*(608+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0620_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0621.size=min 256 (1562275-256*(608+13))
              have he : min 256 (1562275-256*(608+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0621_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0622.size=min 256 (1562275-256*(608+14))
              have he : min 256 (1562275-256*(608+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0622_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0623.size=min 256 (1562275-256*(608+15))
              have he : min 256 (1562275-256*(608+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0623_size_checked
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
              change rawFrame00Block0624.size=min 256 (1562275-256*(608+16))
              have he : min 256 (1562275-256*(608+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0624_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0625.size=min 256 (1562275-256*(608+17))
              have he : min 256 (1562275-256*(608+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0625_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0626.size=min 256 (1562275-256*(608+18))
              have he : min 256 (1562275-256*(608+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0626_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0627.size=min 256 (1562275-256*(608+19))
              have he : min 256 (1562275-256*(608+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0627_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0628.size=min 256 (1562275-256*(608+20))
              have he : min 256 (1562275-256*(608+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0628_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0629.size=min 256 (1562275-256*(608+21))
              have he : min 256 (1562275-256*(608+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0629_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0630.size=min 256 (1562275-256*(608+22))
              have he : min 256 (1562275-256*(608+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0630_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0631.size=min 256 (1562275-256*(608+23))
              have he : min 256 (1562275-256*(608+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0631_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0632.size=min 256 (1562275-256*(608+24))
              have he : min 256 (1562275-256*(608+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0632_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0633.size=min 256 (1562275-256*(608+25))
              have he : min 256 (1562275-256*(608+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0633_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0634.size=min 256 (1562275-256*(608+26))
              have he : min 256 (1562275-256*(608+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0634_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0635.size=min 256 (1562275-256*(608+27))
              have he : min 256 (1562275-256*(608+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0635_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0636.size=min 256 (1562275-256*(608+28))
              have he : min 256 (1562275-256*(608+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0636_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0637.size=min 256 (1562275-256*(608+29))
              have he : min 256 (1562275-256*(608+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0637_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0638.size=min 256 (1562275-256*(608+30))
              have he : min 256 (1562275-256*(608+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0638_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0639.size=min 256 (1562275-256*(608+31))
              have he : min 256 (1562275-256*(608+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0639_size_checked
  ·
    have he : 1562275≤256*(608+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00019Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00019_boundary (b : Nat) (hb : b<32) (hpos : 0<608+b) (hactive : 256*(608+b)<1562275) :
    ((if b=0 then rawPart00019Previous else rawPart00019Lookup (b-1))[255]!).singletonWord <
      ((rawPart00019Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0607[255]!).singletonWord<(rawFrame00Block0608[0]!).singletonWord
            have hs : rawFrame00Block0607.size=256 := beq_iff_eq.mp rawFrame00Block0607_size_checked
            have hh := of_decide_eq_true rawFrame00Block0608_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0608[255]!).singletonWord<(rawFrame00Block0609[0]!).singletonWord
            have hs : rawFrame00Block0608.size=256 := beq_iff_eq.mp rawFrame00Block0608_size_checked
            have hh := of_decide_eq_true rawFrame00Block0609_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0609[255]!).singletonWord<(rawFrame00Block0610[0]!).singletonWord
            have hs : rawFrame00Block0609.size=256 := beq_iff_eq.mp rawFrame00Block0609_size_checked
            have hh := of_decide_eq_true rawFrame00Block0610_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0610[255]!).singletonWord<(rawFrame00Block0611[0]!).singletonWord
            have hs : rawFrame00Block0610.size=256 := beq_iff_eq.mp rawFrame00Block0610_size_checked
            have hh := of_decide_eq_true rawFrame00Block0611_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0611[255]!).singletonWord<(rawFrame00Block0612[0]!).singletonWord
            have hs : rawFrame00Block0611.size=256 := beq_iff_eq.mp rawFrame00Block0611_size_checked
            have hh := of_decide_eq_true rawFrame00Block0612_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0612[255]!).singletonWord<(rawFrame00Block0613[0]!).singletonWord
            have hs : rawFrame00Block0612.size=256 := beq_iff_eq.mp rawFrame00Block0612_size_checked
            have hh := of_decide_eq_true rawFrame00Block0613_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0613[255]!).singletonWord<(rawFrame00Block0614[0]!).singletonWord
            have hs : rawFrame00Block0613.size=256 := beq_iff_eq.mp rawFrame00Block0613_size_checked
            have hh := of_decide_eq_true rawFrame00Block0614_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0614[255]!).singletonWord<(rawFrame00Block0615[0]!).singletonWord
            have hs : rawFrame00Block0614.size=256 := beq_iff_eq.mp rawFrame00Block0614_size_checked
            have hh := of_decide_eq_true rawFrame00Block0615_boundary_checked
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
            change (rawFrame00Block0615[255]!).singletonWord<(rawFrame00Block0616[0]!).singletonWord
            have hs : rawFrame00Block0615.size=256 := beq_iff_eq.mp rawFrame00Block0615_size_checked
            have hh := of_decide_eq_true rawFrame00Block0616_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0616[255]!).singletonWord<(rawFrame00Block0617[0]!).singletonWord
            have hs : rawFrame00Block0616.size=256 := beq_iff_eq.mp rawFrame00Block0616_size_checked
            have hh := of_decide_eq_true rawFrame00Block0617_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0617[255]!).singletonWord<(rawFrame00Block0618[0]!).singletonWord
            have hs : rawFrame00Block0617.size=256 := beq_iff_eq.mp rawFrame00Block0617_size_checked
            have hh := of_decide_eq_true rawFrame00Block0618_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0618[255]!).singletonWord<(rawFrame00Block0619[0]!).singletonWord
            have hs : rawFrame00Block0618.size=256 := beq_iff_eq.mp rawFrame00Block0618_size_checked
            have hh := of_decide_eq_true rawFrame00Block0619_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0619[255]!).singletonWord<(rawFrame00Block0620[0]!).singletonWord
            have hs : rawFrame00Block0619.size=256 := beq_iff_eq.mp rawFrame00Block0619_size_checked
            have hh := of_decide_eq_true rawFrame00Block0620_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0620[255]!).singletonWord<(rawFrame00Block0621[0]!).singletonWord
            have hs : rawFrame00Block0620.size=256 := beq_iff_eq.mp rawFrame00Block0620_size_checked
            have hh := of_decide_eq_true rawFrame00Block0621_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0621[255]!).singletonWord<(rawFrame00Block0622[0]!).singletonWord
            have hs : rawFrame00Block0621.size=256 := beq_iff_eq.mp rawFrame00Block0621_size_checked
            have hh := of_decide_eq_true rawFrame00Block0622_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0622[255]!).singletonWord<(rawFrame00Block0623[0]!).singletonWord
            have hs : rawFrame00Block0622.size=256 := beq_iff_eq.mp rawFrame00Block0622_size_checked
            have hh := of_decide_eq_true rawFrame00Block0623_boundary_checked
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
            change (rawFrame00Block0623[255]!).singletonWord<(rawFrame00Block0624[0]!).singletonWord
            have hs : rawFrame00Block0623.size=256 := beq_iff_eq.mp rawFrame00Block0623_size_checked
            have hh := of_decide_eq_true rawFrame00Block0624_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0624[255]!).singletonWord<(rawFrame00Block0625[0]!).singletonWord
            have hs : rawFrame00Block0624.size=256 := beq_iff_eq.mp rawFrame00Block0624_size_checked
            have hh := of_decide_eq_true rawFrame00Block0625_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0625[255]!).singletonWord<(rawFrame00Block0626[0]!).singletonWord
            have hs : rawFrame00Block0625.size=256 := beq_iff_eq.mp rawFrame00Block0625_size_checked
            have hh := of_decide_eq_true rawFrame00Block0626_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0626[255]!).singletonWord<(rawFrame00Block0627[0]!).singletonWord
            have hs : rawFrame00Block0626.size=256 := beq_iff_eq.mp rawFrame00Block0626_size_checked
            have hh := of_decide_eq_true rawFrame00Block0627_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0627[255]!).singletonWord<(rawFrame00Block0628[0]!).singletonWord
            have hs : rawFrame00Block0627.size=256 := beq_iff_eq.mp rawFrame00Block0627_size_checked
            have hh := of_decide_eq_true rawFrame00Block0628_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0628[255]!).singletonWord<(rawFrame00Block0629[0]!).singletonWord
            have hs : rawFrame00Block0628.size=256 := beq_iff_eq.mp rawFrame00Block0628_size_checked
            have hh := of_decide_eq_true rawFrame00Block0629_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0629[255]!).singletonWord<(rawFrame00Block0630[0]!).singletonWord
            have hs : rawFrame00Block0629.size=256 := beq_iff_eq.mp rawFrame00Block0629_size_checked
            have hh := of_decide_eq_true rawFrame00Block0630_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0630[255]!).singletonWord<(rawFrame00Block0631[0]!).singletonWord
            have hs : rawFrame00Block0630.size=256 := beq_iff_eq.mp rawFrame00Block0630_size_checked
            have hh := of_decide_eq_true rawFrame00Block0631_boundary_checked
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
            change (rawFrame00Block0631[255]!).singletonWord<(rawFrame00Block0632[0]!).singletonWord
            have hs : rawFrame00Block0631.size=256 := beq_iff_eq.mp rawFrame00Block0631_size_checked
            have hh := of_decide_eq_true rawFrame00Block0632_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0632[255]!).singletonWord<(rawFrame00Block0633[0]!).singletonWord
            have hs : rawFrame00Block0632.size=256 := beq_iff_eq.mp rawFrame00Block0632_size_checked
            have hh := of_decide_eq_true rawFrame00Block0633_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0633[255]!).singletonWord<(rawFrame00Block0634[0]!).singletonWord
            have hs : rawFrame00Block0633.size=256 := beq_iff_eq.mp rawFrame00Block0633_size_checked
            have hh := of_decide_eq_true rawFrame00Block0634_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0634[255]!).singletonWord<(rawFrame00Block0635[0]!).singletonWord
            have hs : rawFrame00Block0634.size=256 := beq_iff_eq.mp rawFrame00Block0634_size_checked
            have hh := of_decide_eq_true rawFrame00Block0635_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0635[255]!).singletonWord<(rawFrame00Block0636[0]!).singletonWord
            have hs : rawFrame00Block0635.size=256 := beq_iff_eq.mp rawFrame00Block0635_size_checked
            have hh := of_decide_eq_true rawFrame00Block0636_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0636[255]!).singletonWord<(rawFrame00Block0637[0]!).singletonWord
            have hs : rawFrame00Block0636.size=256 := beq_iff_eq.mp rawFrame00Block0636_size_checked
            have hh := of_decide_eq_true rawFrame00Block0637_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0637[255]!).singletonWord<(rawFrame00Block0638[0]!).singletonWord
            have hs : rawFrame00Block0637.size=256 := beq_iff_eq.mp rawFrame00Block0637_size_checked
            have hh := of_decide_eq_true rawFrame00Block0638_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0638[255]!).singletonWord<(rawFrame00Block0639[0]!).singletonWord
            have hs : rawFrame00Block0638.size=256 := beq_iff_eq.mp rawFrame00Block0638_size_checked
            have hh := of_decide_eq_true rawFrame00Block0639_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00019_checked
#print axioms RawPart00019_size
#print axioms RawPart00019_boundary

end TanukiP62.RawSyndromeCover.CertificateData
