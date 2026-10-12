import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00166Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part166Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part165Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00166_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00166Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5312=true
              exact rawFrame00Block5312_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5313=true
              exact rawFrame00Block5313_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5314=true
              exact rawFrame00Block5314_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5315=true
              exact rawFrame00Block5315_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5316=true
              exact rawFrame00Block5316_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5317=true
              exact rawFrame00Block5317_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5318=true
              exact rawFrame00Block5318_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5319=true
              exact rawFrame00Block5319_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5320=true
              exact rawFrame00Block5320_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5321=true
              exact rawFrame00Block5321_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5322=true
              exact rawFrame00Block5322_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5323=true
              exact rawFrame00Block5323_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5324=true
              exact rawFrame00Block5324_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5325=true
              exact rawFrame00Block5325_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5326=true
              exact rawFrame00Block5326_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5327=true
              exact rawFrame00Block5327_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5328=true
              exact rawFrame00Block5328_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5329=true
              exact rawFrame00Block5329_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5330=true
              exact rawFrame00Block5330_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5331=true
              exact rawFrame00Block5331_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5332=true
              exact rawFrame00Block5332_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5333=true
              exact rawFrame00Block5333_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5334=true
              exact rawFrame00Block5334_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5335=true
              exact rawFrame00Block5335_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5336=true
              exact rawFrame00Block5336_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5337=true
              exact rawFrame00Block5337_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5338=true
              exact rawFrame00Block5338_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5339=true
              exact rawFrame00Block5339_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5340=true
              exact rawFrame00Block5340_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5341=true
              exact rawFrame00Block5341_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5342=true
              exact rawFrame00Block5342_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5343=true
              exact rawFrame00Block5343_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00166Lookup b)=true
    rw [show rawPart00166Lookup b=#[] by simp only [rawPart00166Lookup,if_neg hc]]
    rfl

theorem RawPart00166_size (b : Nat) (hb : b<32) : (rawPart00166Lookup b).size=min 256 (1562275-256*(5312+b)) := by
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
              change rawFrame00Block5312.size=min 256 (1562275-256*(5312+0))
              have he : min 256 (1562275-256*(5312+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5312_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5313.size=min 256 (1562275-256*(5312+1))
              have he : min 256 (1562275-256*(5312+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5313_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5314.size=min 256 (1562275-256*(5312+2))
              have he : min 256 (1562275-256*(5312+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5314_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5315.size=min 256 (1562275-256*(5312+3))
              have he : min 256 (1562275-256*(5312+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5315_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5316.size=min 256 (1562275-256*(5312+4))
              have he : min 256 (1562275-256*(5312+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5316_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5317.size=min 256 (1562275-256*(5312+5))
              have he : min 256 (1562275-256*(5312+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5317_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5318.size=min 256 (1562275-256*(5312+6))
              have he : min 256 (1562275-256*(5312+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5318_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5319.size=min 256 (1562275-256*(5312+7))
              have he : min 256 (1562275-256*(5312+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5319_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5320.size=min 256 (1562275-256*(5312+8))
              have he : min 256 (1562275-256*(5312+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5320_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5321.size=min 256 (1562275-256*(5312+9))
              have he : min 256 (1562275-256*(5312+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5321_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5322.size=min 256 (1562275-256*(5312+10))
              have he : min 256 (1562275-256*(5312+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5322_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5323.size=min 256 (1562275-256*(5312+11))
              have he : min 256 (1562275-256*(5312+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5323_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5324.size=min 256 (1562275-256*(5312+12))
              have he : min 256 (1562275-256*(5312+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5324_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5325.size=min 256 (1562275-256*(5312+13))
              have he : min 256 (1562275-256*(5312+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5325_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5326.size=min 256 (1562275-256*(5312+14))
              have he : min 256 (1562275-256*(5312+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5326_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5327.size=min 256 (1562275-256*(5312+15))
              have he : min 256 (1562275-256*(5312+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5327_size_checked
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
              change rawFrame00Block5328.size=min 256 (1562275-256*(5312+16))
              have he : min 256 (1562275-256*(5312+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5328_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5329.size=min 256 (1562275-256*(5312+17))
              have he : min 256 (1562275-256*(5312+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5329_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5330.size=min 256 (1562275-256*(5312+18))
              have he : min 256 (1562275-256*(5312+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5330_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5331.size=min 256 (1562275-256*(5312+19))
              have he : min 256 (1562275-256*(5312+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5331_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5332.size=min 256 (1562275-256*(5312+20))
              have he : min 256 (1562275-256*(5312+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5332_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5333.size=min 256 (1562275-256*(5312+21))
              have he : min 256 (1562275-256*(5312+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5333_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5334.size=min 256 (1562275-256*(5312+22))
              have he : min 256 (1562275-256*(5312+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5334_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5335.size=min 256 (1562275-256*(5312+23))
              have he : min 256 (1562275-256*(5312+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5335_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5336.size=min 256 (1562275-256*(5312+24))
              have he : min 256 (1562275-256*(5312+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5336_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5337.size=min 256 (1562275-256*(5312+25))
              have he : min 256 (1562275-256*(5312+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5337_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5338.size=min 256 (1562275-256*(5312+26))
              have he : min 256 (1562275-256*(5312+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5338_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5339.size=min 256 (1562275-256*(5312+27))
              have he : min 256 (1562275-256*(5312+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5339_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5340.size=min 256 (1562275-256*(5312+28))
              have he : min 256 (1562275-256*(5312+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5340_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5341.size=min 256 (1562275-256*(5312+29))
              have he : min 256 (1562275-256*(5312+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5341_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5342.size=min 256 (1562275-256*(5312+30))
              have he : min 256 (1562275-256*(5312+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5342_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5343.size=min 256 (1562275-256*(5312+31))
              have he : min 256 (1562275-256*(5312+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5343_size_checked
  ·
    have he : 1562275≤256*(5312+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00166Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00166_boundary (b : Nat) (hb : b<32) (hpos : 0<5312+b) (hactive : 256*(5312+b)<1562275) :
    ((if b=0 then rawPart00166Previous else rawPart00166Lookup (b-1))[255]!).singletonWord <
      ((rawPart00166Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5311[255]!).singletonWord<(rawFrame00Block5312[0]!).singletonWord
            have hs : rawFrame00Block5311.size=256 := beq_iff_eq.mp rawFrame00Block5311_size_checked
            have hh := of_decide_eq_true rawFrame00Block5312_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5312[255]!).singletonWord<(rawFrame00Block5313[0]!).singletonWord
            have hs : rawFrame00Block5312.size=256 := beq_iff_eq.mp rawFrame00Block5312_size_checked
            have hh := of_decide_eq_true rawFrame00Block5313_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5313[255]!).singletonWord<(rawFrame00Block5314[0]!).singletonWord
            have hs : rawFrame00Block5313.size=256 := beq_iff_eq.mp rawFrame00Block5313_size_checked
            have hh := of_decide_eq_true rawFrame00Block5314_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5314[255]!).singletonWord<(rawFrame00Block5315[0]!).singletonWord
            have hs : rawFrame00Block5314.size=256 := beq_iff_eq.mp rawFrame00Block5314_size_checked
            have hh := of_decide_eq_true rawFrame00Block5315_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5315[255]!).singletonWord<(rawFrame00Block5316[0]!).singletonWord
            have hs : rawFrame00Block5315.size=256 := beq_iff_eq.mp rawFrame00Block5315_size_checked
            have hh := of_decide_eq_true rawFrame00Block5316_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5316[255]!).singletonWord<(rawFrame00Block5317[0]!).singletonWord
            have hs : rawFrame00Block5316.size=256 := beq_iff_eq.mp rawFrame00Block5316_size_checked
            have hh := of_decide_eq_true rawFrame00Block5317_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5317[255]!).singletonWord<(rawFrame00Block5318[0]!).singletonWord
            have hs : rawFrame00Block5317.size=256 := beq_iff_eq.mp rawFrame00Block5317_size_checked
            have hh := of_decide_eq_true rawFrame00Block5318_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5318[255]!).singletonWord<(rawFrame00Block5319[0]!).singletonWord
            have hs : rawFrame00Block5318.size=256 := beq_iff_eq.mp rawFrame00Block5318_size_checked
            have hh := of_decide_eq_true rawFrame00Block5319_boundary_checked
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
            change (rawFrame00Block5319[255]!).singletonWord<(rawFrame00Block5320[0]!).singletonWord
            have hs : rawFrame00Block5319.size=256 := beq_iff_eq.mp rawFrame00Block5319_size_checked
            have hh := of_decide_eq_true rawFrame00Block5320_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5320[255]!).singletonWord<(rawFrame00Block5321[0]!).singletonWord
            have hs : rawFrame00Block5320.size=256 := beq_iff_eq.mp rawFrame00Block5320_size_checked
            have hh := of_decide_eq_true rawFrame00Block5321_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5321[255]!).singletonWord<(rawFrame00Block5322[0]!).singletonWord
            have hs : rawFrame00Block5321.size=256 := beq_iff_eq.mp rawFrame00Block5321_size_checked
            have hh := of_decide_eq_true rawFrame00Block5322_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5322[255]!).singletonWord<(rawFrame00Block5323[0]!).singletonWord
            have hs : rawFrame00Block5322.size=256 := beq_iff_eq.mp rawFrame00Block5322_size_checked
            have hh := of_decide_eq_true rawFrame00Block5323_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5323[255]!).singletonWord<(rawFrame00Block5324[0]!).singletonWord
            have hs : rawFrame00Block5323.size=256 := beq_iff_eq.mp rawFrame00Block5323_size_checked
            have hh := of_decide_eq_true rawFrame00Block5324_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5324[255]!).singletonWord<(rawFrame00Block5325[0]!).singletonWord
            have hs : rawFrame00Block5324.size=256 := beq_iff_eq.mp rawFrame00Block5324_size_checked
            have hh := of_decide_eq_true rawFrame00Block5325_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5325[255]!).singletonWord<(rawFrame00Block5326[0]!).singletonWord
            have hs : rawFrame00Block5325.size=256 := beq_iff_eq.mp rawFrame00Block5325_size_checked
            have hh := of_decide_eq_true rawFrame00Block5326_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5326[255]!).singletonWord<(rawFrame00Block5327[0]!).singletonWord
            have hs : rawFrame00Block5326.size=256 := beq_iff_eq.mp rawFrame00Block5326_size_checked
            have hh := of_decide_eq_true rawFrame00Block5327_boundary_checked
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
            change (rawFrame00Block5327[255]!).singletonWord<(rawFrame00Block5328[0]!).singletonWord
            have hs : rawFrame00Block5327.size=256 := beq_iff_eq.mp rawFrame00Block5327_size_checked
            have hh := of_decide_eq_true rawFrame00Block5328_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5328[255]!).singletonWord<(rawFrame00Block5329[0]!).singletonWord
            have hs : rawFrame00Block5328.size=256 := beq_iff_eq.mp rawFrame00Block5328_size_checked
            have hh := of_decide_eq_true rawFrame00Block5329_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5329[255]!).singletonWord<(rawFrame00Block5330[0]!).singletonWord
            have hs : rawFrame00Block5329.size=256 := beq_iff_eq.mp rawFrame00Block5329_size_checked
            have hh := of_decide_eq_true rawFrame00Block5330_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5330[255]!).singletonWord<(rawFrame00Block5331[0]!).singletonWord
            have hs : rawFrame00Block5330.size=256 := beq_iff_eq.mp rawFrame00Block5330_size_checked
            have hh := of_decide_eq_true rawFrame00Block5331_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5331[255]!).singletonWord<(rawFrame00Block5332[0]!).singletonWord
            have hs : rawFrame00Block5331.size=256 := beq_iff_eq.mp rawFrame00Block5331_size_checked
            have hh := of_decide_eq_true rawFrame00Block5332_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5332[255]!).singletonWord<(rawFrame00Block5333[0]!).singletonWord
            have hs : rawFrame00Block5332.size=256 := beq_iff_eq.mp rawFrame00Block5332_size_checked
            have hh := of_decide_eq_true rawFrame00Block5333_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5333[255]!).singletonWord<(rawFrame00Block5334[0]!).singletonWord
            have hs : rawFrame00Block5333.size=256 := beq_iff_eq.mp rawFrame00Block5333_size_checked
            have hh := of_decide_eq_true rawFrame00Block5334_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5334[255]!).singletonWord<(rawFrame00Block5335[0]!).singletonWord
            have hs : rawFrame00Block5334.size=256 := beq_iff_eq.mp rawFrame00Block5334_size_checked
            have hh := of_decide_eq_true rawFrame00Block5335_boundary_checked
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
            change (rawFrame00Block5335[255]!).singletonWord<(rawFrame00Block5336[0]!).singletonWord
            have hs : rawFrame00Block5335.size=256 := beq_iff_eq.mp rawFrame00Block5335_size_checked
            have hh := of_decide_eq_true rawFrame00Block5336_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5336[255]!).singletonWord<(rawFrame00Block5337[0]!).singletonWord
            have hs : rawFrame00Block5336.size=256 := beq_iff_eq.mp rawFrame00Block5336_size_checked
            have hh := of_decide_eq_true rawFrame00Block5337_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5337[255]!).singletonWord<(rawFrame00Block5338[0]!).singletonWord
            have hs : rawFrame00Block5337.size=256 := beq_iff_eq.mp rawFrame00Block5337_size_checked
            have hh := of_decide_eq_true rawFrame00Block5338_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5338[255]!).singletonWord<(rawFrame00Block5339[0]!).singletonWord
            have hs : rawFrame00Block5338.size=256 := beq_iff_eq.mp rawFrame00Block5338_size_checked
            have hh := of_decide_eq_true rawFrame00Block5339_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5339[255]!).singletonWord<(rawFrame00Block5340[0]!).singletonWord
            have hs : rawFrame00Block5339.size=256 := beq_iff_eq.mp rawFrame00Block5339_size_checked
            have hh := of_decide_eq_true rawFrame00Block5340_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5340[255]!).singletonWord<(rawFrame00Block5341[0]!).singletonWord
            have hs : rawFrame00Block5340.size=256 := beq_iff_eq.mp rawFrame00Block5340_size_checked
            have hh := of_decide_eq_true rawFrame00Block5341_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5341[255]!).singletonWord<(rawFrame00Block5342[0]!).singletonWord
            have hs : rawFrame00Block5341.size=256 := beq_iff_eq.mp rawFrame00Block5341_size_checked
            have hh := of_decide_eq_true rawFrame00Block5342_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5342[255]!).singletonWord<(rawFrame00Block5343[0]!).singletonWord
            have hs : rawFrame00Block5342.size=256 := beq_iff_eq.mp rawFrame00Block5342_size_checked
            have hh := of_decide_eq_true rawFrame00Block5343_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00166_checked
#print axioms RawPart00166_size
#print axioms RawPart00166_boundary

end TanukiP62.RawSyndromeCover.CertificateData
