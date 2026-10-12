import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00023Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part023Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part022Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00023_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00023Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0736=true
              exact rawFrame00Block0736_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0737=true
              exact rawFrame00Block0737_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0738=true
              exact rawFrame00Block0738_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0739=true
              exact rawFrame00Block0739_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0740=true
              exact rawFrame00Block0740_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0741=true
              exact rawFrame00Block0741_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0742=true
              exact rawFrame00Block0742_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0743=true
              exact rawFrame00Block0743_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0744=true
              exact rawFrame00Block0744_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0745=true
              exact rawFrame00Block0745_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0746=true
              exact rawFrame00Block0746_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0747=true
              exact rawFrame00Block0747_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0748=true
              exact rawFrame00Block0748_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0749=true
              exact rawFrame00Block0749_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0750=true
              exact rawFrame00Block0750_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0751=true
              exact rawFrame00Block0751_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0752=true
              exact rawFrame00Block0752_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0753=true
              exact rawFrame00Block0753_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0754=true
              exact rawFrame00Block0754_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0755=true
              exact rawFrame00Block0755_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0756=true
              exact rawFrame00Block0756_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0757=true
              exact rawFrame00Block0757_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0758=true
              exact rawFrame00Block0758_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0759=true
              exact rawFrame00Block0759_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0760=true
              exact rawFrame00Block0760_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0761=true
              exact rawFrame00Block0761_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0762=true
              exact rawFrame00Block0762_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0763=true
              exact rawFrame00Block0763_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0764=true
              exact rawFrame00Block0764_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0765=true
              exact rawFrame00Block0765_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0766=true
              exact rawFrame00Block0766_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0767=true
              exact rawFrame00Block0767_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00023Lookup b)=true
    rw [show rawPart00023Lookup b=#[] by simp only [rawPart00023Lookup,if_neg hc]]
    rfl

theorem RawPart00023_size (b : Nat) (hb : b<32) : (rawPart00023Lookup b).size=min 256 (1562275-256*(736+b)) := by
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
              change rawFrame00Block0736.size=min 256 (1562275-256*(736+0))
              have he : min 256 (1562275-256*(736+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0736_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0737.size=min 256 (1562275-256*(736+1))
              have he : min 256 (1562275-256*(736+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0737_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0738.size=min 256 (1562275-256*(736+2))
              have he : min 256 (1562275-256*(736+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0738_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0739.size=min 256 (1562275-256*(736+3))
              have he : min 256 (1562275-256*(736+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0739_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0740.size=min 256 (1562275-256*(736+4))
              have he : min 256 (1562275-256*(736+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0740_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0741.size=min 256 (1562275-256*(736+5))
              have he : min 256 (1562275-256*(736+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0741_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0742.size=min 256 (1562275-256*(736+6))
              have he : min 256 (1562275-256*(736+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0742_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0743.size=min 256 (1562275-256*(736+7))
              have he : min 256 (1562275-256*(736+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0743_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0744.size=min 256 (1562275-256*(736+8))
              have he : min 256 (1562275-256*(736+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0744_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0745.size=min 256 (1562275-256*(736+9))
              have he : min 256 (1562275-256*(736+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0745_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0746.size=min 256 (1562275-256*(736+10))
              have he : min 256 (1562275-256*(736+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0746_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0747.size=min 256 (1562275-256*(736+11))
              have he : min 256 (1562275-256*(736+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0747_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0748.size=min 256 (1562275-256*(736+12))
              have he : min 256 (1562275-256*(736+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0748_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0749.size=min 256 (1562275-256*(736+13))
              have he : min 256 (1562275-256*(736+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0749_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0750.size=min 256 (1562275-256*(736+14))
              have he : min 256 (1562275-256*(736+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0750_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0751.size=min 256 (1562275-256*(736+15))
              have he : min 256 (1562275-256*(736+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0751_size_checked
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
              change rawFrame00Block0752.size=min 256 (1562275-256*(736+16))
              have he : min 256 (1562275-256*(736+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0752_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0753.size=min 256 (1562275-256*(736+17))
              have he : min 256 (1562275-256*(736+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0753_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0754.size=min 256 (1562275-256*(736+18))
              have he : min 256 (1562275-256*(736+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0754_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0755.size=min 256 (1562275-256*(736+19))
              have he : min 256 (1562275-256*(736+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0755_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0756.size=min 256 (1562275-256*(736+20))
              have he : min 256 (1562275-256*(736+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0756_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0757.size=min 256 (1562275-256*(736+21))
              have he : min 256 (1562275-256*(736+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0757_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0758.size=min 256 (1562275-256*(736+22))
              have he : min 256 (1562275-256*(736+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0758_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0759.size=min 256 (1562275-256*(736+23))
              have he : min 256 (1562275-256*(736+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0759_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0760.size=min 256 (1562275-256*(736+24))
              have he : min 256 (1562275-256*(736+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0760_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0761.size=min 256 (1562275-256*(736+25))
              have he : min 256 (1562275-256*(736+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0761_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0762.size=min 256 (1562275-256*(736+26))
              have he : min 256 (1562275-256*(736+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0762_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0763.size=min 256 (1562275-256*(736+27))
              have he : min 256 (1562275-256*(736+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0763_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0764.size=min 256 (1562275-256*(736+28))
              have he : min 256 (1562275-256*(736+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0764_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0765.size=min 256 (1562275-256*(736+29))
              have he : min 256 (1562275-256*(736+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0765_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0766.size=min 256 (1562275-256*(736+30))
              have he : min 256 (1562275-256*(736+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0766_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0767.size=min 256 (1562275-256*(736+31))
              have he : min 256 (1562275-256*(736+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0767_size_checked
  ·
    have he : 1562275≤256*(736+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00023Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00023_boundary (b : Nat) (hb : b<32) (hpos : 0<736+b) (hactive : 256*(736+b)<1562275) :
    ((if b=0 then rawPart00023Previous else rawPart00023Lookup (b-1))[255]!).singletonWord <
      ((rawPart00023Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0735[255]!).singletonWord<(rawFrame00Block0736[0]!).singletonWord
            have hs : rawFrame00Block0735.size=256 := beq_iff_eq.mp rawFrame00Block0735_size_checked
            have hh := of_decide_eq_true rawFrame00Block0736_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0736[255]!).singletonWord<(rawFrame00Block0737[0]!).singletonWord
            have hs : rawFrame00Block0736.size=256 := beq_iff_eq.mp rawFrame00Block0736_size_checked
            have hh := of_decide_eq_true rawFrame00Block0737_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0737[255]!).singletonWord<(rawFrame00Block0738[0]!).singletonWord
            have hs : rawFrame00Block0737.size=256 := beq_iff_eq.mp rawFrame00Block0737_size_checked
            have hh := of_decide_eq_true rawFrame00Block0738_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0738[255]!).singletonWord<(rawFrame00Block0739[0]!).singletonWord
            have hs : rawFrame00Block0738.size=256 := beq_iff_eq.mp rawFrame00Block0738_size_checked
            have hh := of_decide_eq_true rawFrame00Block0739_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0739[255]!).singletonWord<(rawFrame00Block0740[0]!).singletonWord
            have hs : rawFrame00Block0739.size=256 := beq_iff_eq.mp rawFrame00Block0739_size_checked
            have hh := of_decide_eq_true rawFrame00Block0740_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0740[255]!).singletonWord<(rawFrame00Block0741[0]!).singletonWord
            have hs : rawFrame00Block0740.size=256 := beq_iff_eq.mp rawFrame00Block0740_size_checked
            have hh := of_decide_eq_true rawFrame00Block0741_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0741[255]!).singletonWord<(rawFrame00Block0742[0]!).singletonWord
            have hs : rawFrame00Block0741.size=256 := beq_iff_eq.mp rawFrame00Block0741_size_checked
            have hh := of_decide_eq_true rawFrame00Block0742_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0742[255]!).singletonWord<(rawFrame00Block0743[0]!).singletonWord
            have hs : rawFrame00Block0742.size=256 := beq_iff_eq.mp rawFrame00Block0742_size_checked
            have hh := of_decide_eq_true rawFrame00Block0743_boundary_checked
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
            change (rawFrame00Block0743[255]!).singletonWord<(rawFrame00Block0744[0]!).singletonWord
            have hs : rawFrame00Block0743.size=256 := beq_iff_eq.mp rawFrame00Block0743_size_checked
            have hh := of_decide_eq_true rawFrame00Block0744_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0744[255]!).singletonWord<(rawFrame00Block0745[0]!).singletonWord
            have hs : rawFrame00Block0744.size=256 := beq_iff_eq.mp rawFrame00Block0744_size_checked
            have hh := of_decide_eq_true rawFrame00Block0745_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0745[255]!).singletonWord<(rawFrame00Block0746[0]!).singletonWord
            have hs : rawFrame00Block0745.size=256 := beq_iff_eq.mp rawFrame00Block0745_size_checked
            have hh := of_decide_eq_true rawFrame00Block0746_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0746[255]!).singletonWord<(rawFrame00Block0747[0]!).singletonWord
            have hs : rawFrame00Block0746.size=256 := beq_iff_eq.mp rawFrame00Block0746_size_checked
            have hh := of_decide_eq_true rawFrame00Block0747_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0747[255]!).singletonWord<(rawFrame00Block0748[0]!).singletonWord
            have hs : rawFrame00Block0747.size=256 := beq_iff_eq.mp rawFrame00Block0747_size_checked
            have hh := of_decide_eq_true rawFrame00Block0748_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0748[255]!).singletonWord<(rawFrame00Block0749[0]!).singletonWord
            have hs : rawFrame00Block0748.size=256 := beq_iff_eq.mp rawFrame00Block0748_size_checked
            have hh := of_decide_eq_true rawFrame00Block0749_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0749[255]!).singletonWord<(rawFrame00Block0750[0]!).singletonWord
            have hs : rawFrame00Block0749.size=256 := beq_iff_eq.mp rawFrame00Block0749_size_checked
            have hh := of_decide_eq_true rawFrame00Block0750_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0750[255]!).singletonWord<(rawFrame00Block0751[0]!).singletonWord
            have hs : rawFrame00Block0750.size=256 := beq_iff_eq.mp rawFrame00Block0750_size_checked
            have hh := of_decide_eq_true rawFrame00Block0751_boundary_checked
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
            change (rawFrame00Block0751[255]!).singletonWord<(rawFrame00Block0752[0]!).singletonWord
            have hs : rawFrame00Block0751.size=256 := beq_iff_eq.mp rawFrame00Block0751_size_checked
            have hh := of_decide_eq_true rawFrame00Block0752_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0752[255]!).singletonWord<(rawFrame00Block0753[0]!).singletonWord
            have hs : rawFrame00Block0752.size=256 := beq_iff_eq.mp rawFrame00Block0752_size_checked
            have hh := of_decide_eq_true rawFrame00Block0753_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0753[255]!).singletonWord<(rawFrame00Block0754[0]!).singletonWord
            have hs : rawFrame00Block0753.size=256 := beq_iff_eq.mp rawFrame00Block0753_size_checked
            have hh := of_decide_eq_true rawFrame00Block0754_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0754[255]!).singletonWord<(rawFrame00Block0755[0]!).singletonWord
            have hs : rawFrame00Block0754.size=256 := beq_iff_eq.mp rawFrame00Block0754_size_checked
            have hh := of_decide_eq_true rawFrame00Block0755_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0755[255]!).singletonWord<(rawFrame00Block0756[0]!).singletonWord
            have hs : rawFrame00Block0755.size=256 := beq_iff_eq.mp rawFrame00Block0755_size_checked
            have hh := of_decide_eq_true rawFrame00Block0756_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0756[255]!).singletonWord<(rawFrame00Block0757[0]!).singletonWord
            have hs : rawFrame00Block0756.size=256 := beq_iff_eq.mp rawFrame00Block0756_size_checked
            have hh := of_decide_eq_true rawFrame00Block0757_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0757[255]!).singletonWord<(rawFrame00Block0758[0]!).singletonWord
            have hs : rawFrame00Block0757.size=256 := beq_iff_eq.mp rawFrame00Block0757_size_checked
            have hh := of_decide_eq_true rawFrame00Block0758_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0758[255]!).singletonWord<(rawFrame00Block0759[0]!).singletonWord
            have hs : rawFrame00Block0758.size=256 := beq_iff_eq.mp rawFrame00Block0758_size_checked
            have hh := of_decide_eq_true rawFrame00Block0759_boundary_checked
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
            change (rawFrame00Block0759[255]!).singletonWord<(rawFrame00Block0760[0]!).singletonWord
            have hs : rawFrame00Block0759.size=256 := beq_iff_eq.mp rawFrame00Block0759_size_checked
            have hh := of_decide_eq_true rawFrame00Block0760_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0760[255]!).singletonWord<(rawFrame00Block0761[0]!).singletonWord
            have hs : rawFrame00Block0760.size=256 := beq_iff_eq.mp rawFrame00Block0760_size_checked
            have hh := of_decide_eq_true rawFrame00Block0761_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0761[255]!).singletonWord<(rawFrame00Block0762[0]!).singletonWord
            have hs : rawFrame00Block0761.size=256 := beq_iff_eq.mp rawFrame00Block0761_size_checked
            have hh := of_decide_eq_true rawFrame00Block0762_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0762[255]!).singletonWord<(rawFrame00Block0763[0]!).singletonWord
            have hs : rawFrame00Block0762.size=256 := beq_iff_eq.mp rawFrame00Block0762_size_checked
            have hh := of_decide_eq_true rawFrame00Block0763_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0763[255]!).singletonWord<(rawFrame00Block0764[0]!).singletonWord
            have hs : rawFrame00Block0763.size=256 := beq_iff_eq.mp rawFrame00Block0763_size_checked
            have hh := of_decide_eq_true rawFrame00Block0764_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0764[255]!).singletonWord<(rawFrame00Block0765[0]!).singletonWord
            have hs : rawFrame00Block0764.size=256 := beq_iff_eq.mp rawFrame00Block0764_size_checked
            have hh := of_decide_eq_true rawFrame00Block0765_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0765[255]!).singletonWord<(rawFrame00Block0766[0]!).singletonWord
            have hs : rawFrame00Block0765.size=256 := beq_iff_eq.mp rawFrame00Block0765_size_checked
            have hh := of_decide_eq_true rawFrame00Block0766_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0766[255]!).singletonWord<(rawFrame00Block0767[0]!).singletonWord
            have hs : rawFrame00Block0766.size=256 := beq_iff_eq.mp rawFrame00Block0766_size_checked
            have hh := of_decide_eq_true rawFrame00Block0767_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00023_checked
#print axioms RawPart00023_size
#print axioms RawPart00023_boundary

end TanukiP62.RawSyndromeCover.CertificateData
