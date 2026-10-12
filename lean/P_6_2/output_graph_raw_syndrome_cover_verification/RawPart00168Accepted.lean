import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00168Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part168Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part167Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00168_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00168Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5376=true
              exact rawFrame00Block5376_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5377=true
              exact rawFrame00Block5377_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5378=true
              exact rawFrame00Block5378_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5379=true
              exact rawFrame00Block5379_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5380=true
              exact rawFrame00Block5380_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5381=true
              exact rawFrame00Block5381_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5382=true
              exact rawFrame00Block5382_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5383=true
              exact rawFrame00Block5383_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5384=true
              exact rawFrame00Block5384_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5385=true
              exact rawFrame00Block5385_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5386=true
              exact rawFrame00Block5386_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5387=true
              exact rawFrame00Block5387_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5388=true
              exact rawFrame00Block5388_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5389=true
              exact rawFrame00Block5389_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5390=true
              exact rawFrame00Block5390_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5391=true
              exact rawFrame00Block5391_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5392=true
              exact rawFrame00Block5392_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5393=true
              exact rawFrame00Block5393_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5394=true
              exact rawFrame00Block5394_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5395=true
              exact rawFrame00Block5395_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5396=true
              exact rawFrame00Block5396_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5397=true
              exact rawFrame00Block5397_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5398=true
              exact rawFrame00Block5398_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5399=true
              exact rawFrame00Block5399_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5400=true
              exact rawFrame00Block5400_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5401=true
              exact rawFrame00Block5401_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5402=true
              exact rawFrame00Block5402_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5403=true
              exact rawFrame00Block5403_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5404=true
              exact rawFrame00Block5404_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5405=true
              exact rawFrame00Block5405_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5406=true
              exact rawFrame00Block5406_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5407=true
              exact rawFrame00Block5407_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00168Lookup b)=true
    rw [show rawPart00168Lookup b=#[] by simp only [rawPart00168Lookup,if_neg hc]]
    rfl

theorem RawPart00168_size (b : Nat) (hb : b<32) : (rawPart00168Lookup b).size=min 256 (1562275-256*(5376+b)) := by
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
              change rawFrame00Block5376.size=min 256 (1562275-256*(5376+0))
              have he : min 256 (1562275-256*(5376+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5376_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5377.size=min 256 (1562275-256*(5376+1))
              have he : min 256 (1562275-256*(5376+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5377_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5378.size=min 256 (1562275-256*(5376+2))
              have he : min 256 (1562275-256*(5376+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5378_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5379.size=min 256 (1562275-256*(5376+3))
              have he : min 256 (1562275-256*(5376+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5379_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5380.size=min 256 (1562275-256*(5376+4))
              have he : min 256 (1562275-256*(5376+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5380_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5381.size=min 256 (1562275-256*(5376+5))
              have he : min 256 (1562275-256*(5376+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5381_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5382.size=min 256 (1562275-256*(5376+6))
              have he : min 256 (1562275-256*(5376+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5382_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5383.size=min 256 (1562275-256*(5376+7))
              have he : min 256 (1562275-256*(5376+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5383_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5384.size=min 256 (1562275-256*(5376+8))
              have he : min 256 (1562275-256*(5376+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5384_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5385.size=min 256 (1562275-256*(5376+9))
              have he : min 256 (1562275-256*(5376+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5385_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5386.size=min 256 (1562275-256*(5376+10))
              have he : min 256 (1562275-256*(5376+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5386_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5387.size=min 256 (1562275-256*(5376+11))
              have he : min 256 (1562275-256*(5376+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5387_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5388.size=min 256 (1562275-256*(5376+12))
              have he : min 256 (1562275-256*(5376+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5388_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5389.size=min 256 (1562275-256*(5376+13))
              have he : min 256 (1562275-256*(5376+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5389_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5390.size=min 256 (1562275-256*(5376+14))
              have he : min 256 (1562275-256*(5376+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5390_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5391.size=min 256 (1562275-256*(5376+15))
              have he : min 256 (1562275-256*(5376+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5391_size_checked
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
              change rawFrame00Block5392.size=min 256 (1562275-256*(5376+16))
              have he : min 256 (1562275-256*(5376+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5392_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5393.size=min 256 (1562275-256*(5376+17))
              have he : min 256 (1562275-256*(5376+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5393_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5394.size=min 256 (1562275-256*(5376+18))
              have he : min 256 (1562275-256*(5376+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5394_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5395.size=min 256 (1562275-256*(5376+19))
              have he : min 256 (1562275-256*(5376+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5395_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5396.size=min 256 (1562275-256*(5376+20))
              have he : min 256 (1562275-256*(5376+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5396_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5397.size=min 256 (1562275-256*(5376+21))
              have he : min 256 (1562275-256*(5376+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5397_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5398.size=min 256 (1562275-256*(5376+22))
              have he : min 256 (1562275-256*(5376+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5398_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5399.size=min 256 (1562275-256*(5376+23))
              have he : min 256 (1562275-256*(5376+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5399_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5400.size=min 256 (1562275-256*(5376+24))
              have he : min 256 (1562275-256*(5376+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5400_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5401.size=min 256 (1562275-256*(5376+25))
              have he : min 256 (1562275-256*(5376+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5401_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5402.size=min 256 (1562275-256*(5376+26))
              have he : min 256 (1562275-256*(5376+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5402_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5403.size=min 256 (1562275-256*(5376+27))
              have he : min 256 (1562275-256*(5376+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5403_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5404.size=min 256 (1562275-256*(5376+28))
              have he : min 256 (1562275-256*(5376+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5404_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5405.size=min 256 (1562275-256*(5376+29))
              have he : min 256 (1562275-256*(5376+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5405_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5406.size=min 256 (1562275-256*(5376+30))
              have he : min 256 (1562275-256*(5376+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5406_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5407.size=min 256 (1562275-256*(5376+31))
              have he : min 256 (1562275-256*(5376+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5407_size_checked
  ·
    have he : 1562275≤256*(5376+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00168Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00168_boundary (b : Nat) (hb : b<32) (hpos : 0<5376+b) (hactive : 256*(5376+b)<1562275) :
    ((if b=0 then rawPart00168Previous else rawPart00168Lookup (b-1))[255]!).singletonWord <
      ((rawPart00168Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5375[255]!).singletonWord<(rawFrame00Block5376[0]!).singletonWord
            have hs : rawFrame00Block5375.size=256 := beq_iff_eq.mp rawFrame00Block5375_size_checked
            have hh := of_decide_eq_true rawFrame00Block5376_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5376[255]!).singletonWord<(rawFrame00Block5377[0]!).singletonWord
            have hs : rawFrame00Block5376.size=256 := beq_iff_eq.mp rawFrame00Block5376_size_checked
            have hh := of_decide_eq_true rawFrame00Block5377_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5377[255]!).singletonWord<(rawFrame00Block5378[0]!).singletonWord
            have hs : rawFrame00Block5377.size=256 := beq_iff_eq.mp rawFrame00Block5377_size_checked
            have hh := of_decide_eq_true rawFrame00Block5378_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5378[255]!).singletonWord<(rawFrame00Block5379[0]!).singletonWord
            have hs : rawFrame00Block5378.size=256 := beq_iff_eq.mp rawFrame00Block5378_size_checked
            have hh := of_decide_eq_true rawFrame00Block5379_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5379[255]!).singletonWord<(rawFrame00Block5380[0]!).singletonWord
            have hs : rawFrame00Block5379.size=256 := beq_iff_eq.mp rawFrame00Block5379_size_checked
            have hh := of_decide_eq_true rawFrame00Block5380_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5380[255]!).singletonWord<(rawFrame00Block5381[0]!).singletonWord
            have hs : rawFrame00Block5380.size=256 := beq_iff_eq.mp rawFrame00Block5380_size_checked
            have hh := of_decide_eq_true rawFrame00Block5381_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5381[255]!).singletonWord<(rawFrame00Block5382[0]!).singletonWord
            have hs : rawFrame00Block5381.size=256 := beq_iff_eq.mp rawFrame00Block5381_size_checked
            have hh := of_decide_eq_true rawFrame00Block5382_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5382[255]!).singletonWord<(rawFrame00Block5383[0]!).singletonWord
            have hs : rawFrame00Block5382.size=256 := beq_iff_eq.mp rawFrame00Block5382_size_checked
            have hh := of_decide_eq_true rawFrame00Block5383_boundary_checked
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
            change (rawFrame00Block5383[255]!).singletonWord<(rawFrame00Block5384[0]!).singletonWord
            have hs : rawFrame00Block5383.size=256 := beq_iff_eq.mp rawFrame00Block5383_size_checked
            have hh := of_decide_eq_true rawFrame00Block5384_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5384[255]!).singletonWord<(rawFrame00Block5385[0]!).singletonWord
            have hs : rawFrame00Block5384.size=256 := beq_iff_eq.mp rawFrame00Block5384_size_checked
            have hh := of_decide_eq_true rawFrame00Block5385_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5385[255]!).singletonWord<(rawFrame00Block5386[0]!).singletonWord
            have hs : rawFrame00Block5385.size=256 := beq_iff_eq.mp rawFrame00Block5385_size_checked
            have hh := of_decide_eq_true rawFrame00Block5386_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5386[255]!).singletonWord<(rawFrame00Block5387[0]!).singletonWord
            have hs : rawFrame00Block5386.size=256 := beq_iff_eq.mp rawFrame00Block5386_size_checked
            have hh := of_decide_eq_true rawFrame00Block5387_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5387[255]!).singletonWord<(rawFrame00Block5388[0]!).singletonWord
            have hs : rawFrame00Block5387.size=256 := beq_iff_eq.mp rawFrame00Block5387_size_checked
            have hh := of_decide_eq_true rawFrame00Block5388_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5388[255]!).singletonWord<(rawFrame00Block5389[0]!).singletonWord
            have hs : rawFrame00Block5388.size=256 := beq_iff_eq.mp rawFrame00Block5388_size_checked
            have hh := of_decide_eq_true rawFrame00Block5389_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5389[255]!).singletonWord<(rawFrame00Block5390[0]!).singletonWord
            have hs : rawFrame00Block5389.size=256 := beq_iff_eq.mp rawFrame00Block5389_size_checked
            have hh := of_decide_eq_true rawFrame00Block5390_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5390[255]!).singletonWord<(rawFrame00Block5391[0]!).singletonWord
            have hs : rawFrame00Block5390.size=256 := beq_iff_eq.mp rawFrame00Block5390_size_checked
            have hh := of_decide_eq_true rawFrame00Block5391_boundary_checked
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
            change (rawFrame00Block5391[255]!).singletonWord<(rawFrame00Block5392[0]!).singletonWord
            have hs : rawFrame00Block5391.size=256 := beq_iff_eq.mp rawFrame00Block5391_size_checked
            have hh := of_decide_eq_true rawFrame00Block5392_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5392[255]!).singletonWord<(rawFrame00Block5393[0]!).singletonWord
            have hs : rawFrame00Block5392.size=256 := beq_iff_eq.mp rawFrame00Block5392_size_checked
            have hh := of_decide_eq_true rawFrame00Block5393_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5393[255]!).singletonWord<(rawFrame00Block5394[0]!).singletonWord
            have hs : rawFrame00Block5393.size=256 := beq_iff_eq.mp rawFrame00Block5393_size_checked
            have hh := of_decide_eq_true rawFrame00Block5394_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5394[255]!).singletonWord<(rawFrame00Block5395[0]!).singletonWord
            have hs : rawFrame00Block5394.size=256 := beq_iff_eq.mp rawFrame00Block5394_size_checked
            have hh := of_decide_eq_true rawFrame00Block5395_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5395[255]!).singletonWord<(rawFrame00Block5396[0]!).singletonWord
            have hs : rawFrame00Block5395.size=256 := beq_iff_eq.mp rawFrame00Block5395_size_checked
            have hh := of_decide_eq_true rawFrame00Block5396_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5396[255]!).singletonWord<(rawFrame00Block5397[0]!).singletonWord
            have hs : rawFrame00Block5396.size=256 := beq_iff_eq.mp rawFrame00Block5396_size_checked
            have hh := of_decide_eq_true rawFrame00Block5397_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5397[255]!).singletonWord<(rawFrame00Block5398[0]!).singletonWord
            have hs : rawFrame00Block5397.size=256 := beq_iff_eq.mp rawFrame00Block5397_size_checked
            have hh := of_decide_eq_true rawFrame00Block5398_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5398[255]!).singletonWord<(rawFrame00Block5399[0]!).singletonWord
            have hs : rawFrame00Block5398.size=256 := beq_iff_eq.mp rawFrame00Block5398_size_checked
            have hh := of_decide_eq_true rawFrame00Block5399_boundary_checked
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
            change (rawFrame00Block5399[255]!).singletonWord<(rawFrame00Block5400[0]!).singletonWord
            have hs : rawFrame00Block5399.size=256 := beq_iff_eq.mp rawFrame00Block5399_size_checked
            have hh := of_decide_eq_true rawFrame00Block5400_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5400[255]!).singletonWord<(rawFrame00Block5401[0]!).singletonWord
            have hs : rawFrame00Block5400.size=256 := beq_iff_eq.mp rawFrame00Block5400_size_checked
            have hh := of_decide_eq_true rawFrame00Block5401_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5401[255]!).singletonWord<(rawFrame00Block5402[0]!).singletonWord
            have hs : rawFrame00Block5401.size=256 := beq_iff_eq.mp rawFrame00Block5401_size_checked
            have hh := of_decide_eq_true rawFrame00Block5402_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5402[255]!).singletonWord<(rawFrame00Block5403[0]!).singletonWord
            have hs : rawFrame00Block5402.size=256 := beq_iff_eq.mp rawFrame00Block5402_size_checked
            have hh := of_decide_eq_true rawFrame00Block5403_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5403[255]!).singletonWord<(rawFrame00Block5404[0]!).singletonWord
            have hs : rawFrame00Block5403.size=256 := beq_iff_eq.mp rawFrame00Block5403_size_checked
            have hh := of_decide_eq_true rawFrame00Block5404_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5404[255]!).singletonWord<(rawFrame00Block5405[0]!).singletonWord
            have hs : rawFrame00Block5404.size=256 := beq_iff_eq.mp rawFrame00Block5404_size_checked
            have hh := of_decide_eq_true rawFrame00Block5405_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5405[255]!).singletonWord<(rawFrame00Block5406[0]!).singletonWord
            have hs : rawFrame00Block5405.size=256 := beq_iff_eq.mp rawFrame00Block5405_size_checked
            have hh := of_decide_eq_true rawFrame00Block5406_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5406[255]!).singletonWord<(rawFrame00Block5407[0]!).singletonWord
            have hs : rawFrame00Block5406.size=256 := beq_iff_eq.mp rawFrame00Block5406_size_checked
            have hh := of_decide_eq_true rawFrame00Block5407_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00168_checked
#print axioms RawPart00168_size
#print axioms RawPart00168_boundary

end TanukiP62.RawSyndromeCover.CertificateData
