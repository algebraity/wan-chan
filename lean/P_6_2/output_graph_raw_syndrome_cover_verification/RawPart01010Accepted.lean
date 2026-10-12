import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart01010Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part010Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part009Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart01010_checked (b : Nat) : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01010Lookup b)=true := by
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
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0320=true
              exact rawFrame01Block0320_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0321=true
              exact rawFrame01Block0321_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0322=true
              exact rawFrame01Block0322_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0323=true
              exact rawFrame01Block0323_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0324=true
              exact rawFrame01Block0324_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0325=true
              exact rawFrame01Block0325_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0326=true
              exact rawFrame01Block0326_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0327=true
              exact rawFrame01Block0327_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0328=true
              exact rawFrame01Block0328_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0329=true
              exact rawFrame01Block0329_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0330=true
              exact rawFrame01Block0330_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0331=true
              exact rawFrame01Block0331_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0332=true
              exact rawFrame01Block0332_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0333=true
              exact rawFrame01Block0333_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0334=true
              exact rawFrame01Block0334_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0335=true
              exact rawFrame01Block0335_checked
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
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0336=true
              exact rawFrame01Block0336_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0337=true
              exact rawFrame01Block0337_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0338=true
              exact rawFrame01Block0338_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0339=true
              exact rawFrame01Block0339_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0340=true
              exact rawFrame01Block0340_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0341=true
              exact rawFrame01Block0341_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0342=true
              exact rawFrame01Block0342_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0343=true
              exact rawFrame01Block0343_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0344=true
              exact rawFrame01Block0344_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0345=true
              exact rawFrame01Block0345_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0346=true
              exact rawFrame01Block0346_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0347=true
              exact rawFrame01Block0347_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0348=true
              exact rawFrame01Block0348_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0349=true
              exact rawFrame01Block0349_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0350=true
              exact rawFrame01Block0350_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0351=true
              exact rawFrame01Block0351_checked
  ·
    change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01010Lookup b)=true
    rw [show rawPart01010Lookup b=#[] by simp only [rawPart01010Lookup,if_neg hc]]
    rfl

theorem RawPart01010_size (b : Nat) (hb : b<32) : (rawPart01010Lookup b).size=min 256 (657800-256*(320+b)) := by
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
              change rawFrame01Block0320.size=min 256 (657800-256*(320+0))
              have he : min 256 (657800-256*(320+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0320_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame01Block0321.size=min 256 (657800-256*(320+1))
              have he : min 256 (657800-256*(320+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0321_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame01Block0322.size=min 256 (657800-256*(320+2))
              have he : min 256 (657800-256*(320+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0322_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame01Block0323.size=min 256 (657800-256*(320+3))
              have he : min 256 (657800-256*(320+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0323_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame01Block0324.size=min 256 (657800-256*(320+4))
              have he : min 256 (657800-256*(320+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0324_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame01Block0325.size=min 256 (657800-256*(320+5))
              have he : min 256 (657800-256*(320+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0325_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame01Block0326.size=min 256 (657800-256*(320+6))
              have he : min 256 (657800-256*(320+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0326_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame01Block0327.size=min 256 (657800-256*(320+7))
              have he : min 256 (657800-256*(320+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0327_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame01Block0328.size=min 256 (657800-256*(320+8))
              have he : min 256 (657800-256*(320+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0328_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame01Block0329.size=min 256 (657800-256*(320+9))
              have he : min 256 (657800-256*(320+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0329_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame01Block0330.size=min 256 (657800-256*(320+10))
              have he : min 256 (657800-256*(320+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0330_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame01Block0331.size=min 256 (657800-256*(320+11))
              have he : min 256 (657800-256*(320+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0331_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame01Block0332.size=min 256 (657800-256*(320+12))
              have he : min 256 (657800-256*(320+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0332_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame01Block0333.size=min 256 (657800-256*(320+13))
              have he : min 256 (657800-256*(320+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0333_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame01Block0334.size=min 256 (657800-256*(320+14))
              have he : min 256 (657800-256*(320+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0334_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame01Block0335.size=min 256 (657800-256*(320+15))
              have he : min 256 (657800-256*(320+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0335_size_checked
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
              change rawFrame01Block0336.size=min 256 (657800-256*(320+16))
              have he : min 256 (657800-256*(320+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0336_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame01Block0337.size=min 256 (657800-256*(320+17))
              have he : min 256 (657800-256*(320+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0337_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame01Block0338.size=min 256 (657800-256*(320+18))
              have he : min 256 (657800-256*(320+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0338_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame01Block0339.size=min 256 (657800-256*(320+19))
              have he : min 256 (657800-256*(320+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0339_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame01Block0340.size=min 256 (657800-256*(320+20))
              have he : min 256 (657800-256*(320+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0340_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame01Block0341.size=min 256 (657800-256*(320+21))
              have he : min 256 (657800-256*(320+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0341_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame01Block0342.size=min 256 (657800-256*(320+22))
              have he : min 256 (657800-256*(320+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0342_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame01Block0343.size=min 256 (657800-256*(320+23))
              have he : min 256 (657800-256*(320+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0343_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame01Block0344.size=min 256 (657800-256*(320+24))
              have he : min 256 (657800-256*(320+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0344_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame01Block0345.size=min 256 (657800-256*(320+25))
              have he : min 256 (657800-256*(320+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0345_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame01Block0346.size=min 256 (657800-256*(320+26))
              have he : min 256 (657800-256*(320+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0346_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame01Block0347.size=min 256 (657800-256*(320+27))
              have he : min 256 (657800-256*(320+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0347_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame01Block0348.size=min 256 (657800-256*(320+28))
              have he : min 256 (657800-256*(320+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0348_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame01Block0349.size=min 256 (657800-256*(320+29))
              have he : min 256 (657800-256*(320+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0349_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame01Block0350.size=min 256 (657800-256*(320+30))
              have he : min 256 (657800-256*(320+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0350_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame01Block0351.size=min 256 (657800-256*(320+31))
              have he : min 256 (657800-256*(320+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0351_size_checked
  ·
    have he : 657800≤256*(320+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart01010Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart01010_boundary (b : Nat) (hb : b<32) (hpos : 0<320+b) (hactive : 256*(320+b)<657800) :
    ((if b=0 then rawPart01010Previous else rawPart01010Lookup (b-1))[255]!).singletonWord <
      ((rawPart01010Lookup b)[0]!).singletonWord := by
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
            change (rawFrame01Block0319[255]!).singletonWord<(rawFrame01Block0320[0]!).singletonWord
            have hs : rawFrame01Block0319.size=256 := beq_iff_eq.mp rawFrame01Block0319_size_checked
            have hh := of_decide_eq_true rawFrame01Block0320_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame01Block0320[255]!).singletonWord<(rawFrame01Block0321[0]!).singletonWord
            have hs : rawFrame01Block0320.size=256 := beq_iff_eq.mp rawFrame01Block0320_size_checked
            have hh := of_decide_eq_true rawFrame01Block0321_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame01Block0321[255]!).singletonWord<(rawFrame01Block0322[0]!).singletonWord
            have hs : rawFrame01Block0321.size=256 := beq_iff_eq.mp rawFrame01Block0321_size_checked
            have hh := of_decide_eq_true rawFrame01Block0322_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame01Block0322[255]!).singletonWord<(rawFrame01Block0323[0]!).singletonWord
            have hs : rawFrame01Block0322.size=256 := beq_iff_eq.mp rawFrame01Block0322_size_checked
            have hh := of_decide_eq_true rawFrame01Block0323_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame01Block0323[255]!).singletonWord<(rawFrame01Block0324[0]!).singletonWord
            have hs : rawFrame01Block0323.size=256 := beq_iff_eq.mp rawFrame01Block0323_size_checked
            have hh := of_decide_eq_true rawFrame01Block0324_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame01Block0324[255]!).singletonWord<(rawFrame01Block0325[0]!).singletonWord
            have hs : rawFrame01Block0324.size=256 := beq_iff_eq.mp rawFrame01Block0324_size_checked
            have hh := of_decide_eq_true rawFrame01Block0325_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame01Block0325[255]!).singletonWord<(rawFrame01Block0326[0]!).singletonWord
            have hs : rawFrame01Block0325.size=256 := beq_iff_eq.mp rawFrame01Block0325_size_checked
            have hh := of_decide_eq_true rawFrame01Block0326_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame01Block0326[255]!).singletonWord<(rawFrame01Block0327[0]!).singletonWord
            have hs : rawFrame01Block0326.size=256 := beq_iff_eq.mp rawFrame01Block0326_size_checked
            have hh := of_decide_eq_true rawFrame01Block0327_boundary_checked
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
            change (rawFrame01Block0327[255]!).singletonWord<(rawFrame01Block0328[0]!).singletonWord
            have hs : rawFrame01Block0327.size=256 := beq_iff_eq.mp rawFrame01Block0327_size_checked
            have hh := of_decide_eq_true rawFrame01Block0328_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame01Block0328[255]!).singletonWord<(rawFrame01Block0329[0]!).singletonWord
            have hs : rawFrame01Block0328.size=256 := beq_iff_eq.mp rawFrame01Block0328_size_checked
            have hh := of_decide_eq_true rawFrame01Block0329_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame01Block0329[255]!).singletonWord<(rawFrame01Block0330[0]!).singletonWord
            have hs : rawFrame01Block0329.size=256 := beq_iff_eq.mp rawFrame01Block0329_size_checked
            have hh := of_decide_eq_true rawFrame01Block0330_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame01Block0330[255]!).singletonWord<(rawFrame01Block0331[0]!).singletonWord
            have hs : rawFrame01Block0330.size=256 := beq_iff_eq.mp rawFrame01Block0330_size_checked
            have hh := of_decide_eq_true rawFrame01Block0331_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame01Block0331[255]!).singletonWord<(rawFrame01Block0332[0]!).singletonWord
            have hs : rawFrame01Block0331.size=256 := beq_iff_eq.mp rawFrame01Block0331_size_checked
            have hh := of_decide_eq_true rawFrame01Block0332_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame01Block0332[255]!).singletonWord<(rawFrame01Block0333[0]!).singletonWord
            have hs : rawFrame01Block0332.size=256 := beq_iff_eq.mp rawFrame01Block0332_size_checked
            have hh := of_decide_eq_true rawFrame01Block0333_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame01Block0333[255]!).singletonWord<(rawFrame01Block0334[0]!).singletonWord
            have hs : rawFrame01Block0333.size=256 := beq_iff_eq.mp rawFrame01Block0333_size_checked
            have hh := of_decide_eq_true rawFrame01Block0334_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame01Block0334[255]!).singletonWord<(rawFrame01Block0335[0]!).singletonWord
            have hs : rawFrame01Block0334.size=256 := beq_iff_eq.mp rawFrame01Block0334_size_checked
            have hh := of_decide_eq_true rawFrame01Block0335_boundary_checked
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
            change (rawFrame01Block0335[255]!).singletonWord<(rawFrame01Block0336[0]!).singletonWord
            have hs : rawFrame01Block0335.size=256 := beq_iff_eq.mp rawFrame01Block0335_size_checked
            have hh := of_decide_eq_true rawFrame01Block0336_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame01Block0336[255]!).singletonWord<(rawFrame01Block0337[0]!).singletonWord
            have hs : rawFrame01Block0336.size=256 := beq_iff_eq.mp rawFrame01Block0336_size_checked
            have hh := of_decide_eq_true rawFrame01Block0337_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame01Block0337[255]!).singletonWord<(rawFrame01Block0338[0]!).singletonWord
            have hs : rawFrame01Block0337.size=256 := beq_iff_eq.mp rawFrame01Block0337_size_checked
            have hh := of_decide_eq_true rawFrame01Block0338_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame01Block0338[255]!).singletonWord<(rawFrame01Block0339[0]!).singletonWord
            have hs : rawFrame01Block0338.size=256 := beq_iff_eq.mp rawFrame01Block0338_size_checked
            have hh := of_decide_eq_true rawFrame01Block0339_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame01Block0339[255]!).singletonWord<(rawFrame01Block0340[0]!).singletonWord
            have hs : rawFrame01Block0339.size=256 := beq_iff_eq.mp rawFrame01Block0339_size_checked
            have hh := of_decide_eq_true rawFrame01Block0340_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame01Block0340[255]!).singletonWord<(rawFrame01Block0341[0]!).singletonWord
            have hs : rawFrame01Block0340.size=256 := beq_iff_eq.mp rawFrame01Block0340_size_checked
            have hh := of_decide_eq_true rawFrame01Block0341_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame01Block0341[255]!).singletonWord<(rawFrame01Block0342[0]!).singletonWord
            have hs : rawFrame01Block0341.size=256 := beq_iff_eq.mp rawFrame01Block0341_size_checked
            have hh := of_decide_eq_true rawFrame01Block0342_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame01Block0342[255]!).singletonWord<(rawFrame01Block0343[0]!).singletonWord
            have hs : rawFrame01Block0342.size=256 := beq_iff_eq.mp rawFrame01Block0342_size_checked
            have hh := of_decide_eq_true rawFrame01Block0343_boundary_checked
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
            change (rawFrame01Block0343[255]!).singletonWord<(rawFrame01Block0344[0]!).singletonWord
            have hs : rawFrame01Block0343.size=256 := beq_iff_eq.mp rawFrame01Block0343_size_checked
            have hh := of_decide_eq_true rawFrame01Block0344_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame01Block0344[255]!).singletonWord<(rawFrame01Block0345[0]!).singletonWord
            have hs : rawFrame01Block0344.size=256 := beq_iff_eq.mp rawFrame01Block0344_size_checked
            have hh := of_decide_eq_true rawFrame01Block0345_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame01Block0345[255]!).singletonWord<(rawFrame01Block0346[0]!).singletonWord
            have hs : rawFrame01Block0345.size=256 := beq_iff_eq.mp rawFrame01Block0345_size_checked
            have hh := of_decide_eq_true rawFrame01Block0346_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame01Block0346[255]!).singletonWord<(rawFrame01Block0347[0]!).singletonWord
            have hs : rawFrame01Block0346.size=256 := beq_iff_eq.mp rawFrame01Block0346_size_checked
            have hh := of_decide_eq_true rawFrame01Block0347_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame01Block0347[255]!).singletonWord<(rawFrame01Block0348[0]!).singletonWord
            have hs : rawFrame01Block0347.size=256 := beq_iff_eq.mp rawFrame01Block0347_size_checked
            have hh := of_decide_eq_true rawFrame01Block0348_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame01Block0348[255]!).singletonWord<(rawFrame01Block0349[0]!).singletonWord
            have hs : rawFrame01Block0348.size=256 := beq_iff_eq.mp rawFrame01Block0348_size_checked
            have hh := of_decide_eq_true rawFrame01Block0349_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame01Block0349[255]!).singletonWord<(rawFrame01Block0350[0]!).singletonWord
            have hs : rawFrame01Block0349.size=256 := beq_iff_eq.mp rawFrame01Block0349_size_checked
            have hh := of_decide_eq_true rawFrame01Block0350_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame01Block0350[255]!).singletonWord<(rawFrame01Block0351[0]!).singletonWord
            have hs : rawFrame01Block0350.size=256 := beq_iff_eq.mp rawFrame01Block0350_size_checked
            have hh := of_decide_eq_true rawFrame01Block0351_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart01010_checked
#print axioms RawPart01010_size
#print axioms RawPart01010_boundary

end TanukiP62.RawSyndromeCover.CertificateData
