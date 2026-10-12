import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00135Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part135Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part134Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00135_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00135Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4320=true
              exact rawFrame00Block4320_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4321=true
              exact rawFrame00Block4321_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4322=true
              exact rawFrame00Block4322_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4323=true
              exact rawFrame00Block4323_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4324=true
              exact rawFrame00Block4324_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4325=true
              exact rawFrame00Block4325_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4326=true
              exact rawFrame00Block4326_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4327=true
              exact rawFrame00Block4327_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4328=true
              exact rawFrame00Block4328_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4329=true
              exact rawFrame00Block4329_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4330=true
              exact rawFrame00Block4330_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4331=true
              exact rawFrame00Block4331_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4332=true
              exact rawFrame00Block4332_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4333=true
              exact rawFrame00Block4333_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4334=true
              exact rawFrame00Block4334_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4335=true
              exact rawFrame00Block4335_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4336=true
              exact rawFrame00Block4336_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4337=true
              exact rawFrame00Block4337_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4338=true
              exact rawFrame00Block4338_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4339=true
              exact rawFrame00Block4339_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4340=true
              exact rawFrame00Block4340_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4341=true
              exact rawFrame00Block4341_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4342=true
              exact rawFrame00Block4342_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4343=true
              exact rawFrame00Block4343_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4344=true
              exact rawFrame00Block4344_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4345=true
              exact rawFrame00Block4345_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4346=true
              exact rawFrame00Block4346_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4347=true
              exact rawFrame00Block4347_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4348=true
              exact rawFrame00Block4348_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4349=true
              exact rawFrame00Block4349_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4350=true
              exact rawFrame00Block4350_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4351=true
              exact rawFrame00Block4351_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00135Lookup b)=true
    rw [show rawPart00135Lookup b=#[] by simp only [rawPart00135Lookup,if_neg hc]]
    rfl

theorem RawPart00135_size (b : Nat) (hb : b<32) : (rawPart00135Lookup b).size=min 256 (1562275-256*(4320+b)) := by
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
              change rawFrame00Block4320.size=min 256 (1562275-256*(4320+0))
              have he : min 256 (1562275-256*(4320+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4320_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4321.size=min 256 (1562275-256*(4320+1))
              have he : min 256 (1562275-256*(4320+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4321_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4322.size=min 256 (1562275-256*(4320+2))
              have he : min 256 (1562275-256*(4320+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4322_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4323.size=min 256 (1562275-256*(4320+3))
              have he : min 256 (1562275-256*(4320+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4323_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4324.size=min 256 (1562275-256*(4320+4))
              have he : min 256 (1562275-256*(4320+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4324_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4325.size=min 256 (1562275-256*(4320+5))
              have he : min 256 (1562275-256*(4320+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4325_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4326.size=min 256 (1562275-256*(4320+6))
              have he : min 256 (1562275-256*(4320+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4326_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4327.size=min 256 (1562275-256*(4320+7))
              have he : min 256 (1562275-256*(4320+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4327_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4328.size=min 256 (1562275-256*(4320+8))
              have he : min 256 (1562275-256*(4320+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4328_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4329.size=min 256 (1562275-256*(4320+9))
              have he : min 256 (1562275-256*(4320+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4329_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4330.size=min 256 (1562275-256*(4320+10))
              have he : min 256 (1562275-256*(4320+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4330_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4331.size=min 256 (1562275-256*(4320+11))
              have he : min 256 (1562275-256*(4320+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4331_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4332.size=min 256 (1562275-256*(4320+12))
              have he : min 256 (1562275-256*(4320+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4332_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4333.size=min 256 (1562275-256*(4320+13))
              have he : min 256 (1562275-256*(4320+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4333_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4334.size=min 256 (1562275-256*(4320+14))
              have he : min 256 (1562275-256*(4320+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4334_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4335.size=min 256 (1562275-256*(4320+15))
              have he : min 256 (1562275-256*(4320+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4335_size_checked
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
              change rawFrame00Block4336.size=min 256 (1562275-256*(4320+16))
              have he : min 256 (1562275-256*(4320+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4336_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4337.size=min 256 (1562275-256*(4320+17))
              have he : min 256 (1562275-256*(4320+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4337_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4338.size=min 256 (1562275-256*(4320+18))
              have he : min 256 (1562275-256*(4320+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4338_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4339.size=min 256 (1562275-256*(4320+19))
              have he : min 256 (1562275-256*(4320+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4339_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4340.size=min 256 (1562275-256*(4320+20))
              have he : min 256 (1562275-256*(4320+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4340_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4341.size=min 256 (1562275-256*(4320+21))
              have he : min 256 (1562275-256*(4320+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4341_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4342.size=min 256 (1562275-256*(4320+22))
              have he : min 256 (1562275-256*(4320+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4342_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4343.size=min 256 (1562275-256*(4320+23))
              have he : min 256 (1562275-256*(4320+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4343_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4344.size=min 256 (1562275-256*(4320+24))
              have he : min 256 (1562275-256*(4320+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4344_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4345.size=min 256 (1562275-256*(4320+25))
              have he : min 256 (1562275-256*(4320+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4345_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4346.size=min 256 (1562275-256*(4320+26))
              have he : min 256 (1562275-256*(4320+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4346_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4347.size=min 256 (1562275-256*(4320+27))
              have he : min 256 (1562275-256*(4320+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4347_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4348.size=min 256 (1562275-256*(4320+28))
              have he : min 256 (1562275-256*(4320+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4348_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4349.size=min 256 (1562275-256*(4320+29))
              have he : min 256 (1562275-256*(4320+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4349_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4350.size=min 256 (1562275-256*(4320+30))
              have he : min 256 (1562275-256*(4320+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4350_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4351.size=min 256 (1562275-256*(4320+31))
              have he : min 256 (1562275-256*(4320+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4351_size_checked
  ·
    have he : 1562275≤256*(4320+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00135Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00135_boundary (b : Nat) (hb : b<32) (hpos : 0<4320+b) (hactive : 256*(4320+b)<1562275) :
    ((if b=0 then rawPart00135Previous else rawPart00135Lookup (b-1))[255]!).singletonWord <
      ((rawPart00135Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4319[255]!).singletonWord<(rawFrame00Block4320[0]!).singletonWord
            have hs : rawFrame00Block4319.size=256 := beq_iff_eq.mp rawFrame00Block4319_size_checked
            have hh := of_decide_eq_true rawFrame00Block4320_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4320[255]!).singletonWord<(rawFrame00Block4321[0]!).singletonWord
            have hs : rawFrame00Block4320.size=256 := beq_iff_eq.mp rawFrame00Block4320_size_checked
            have hh := of_decide_eq_true rawFrame00Block4321_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4321[255]!).singletonWord<(rawFrame00Block4322[0]!).singletonWord
            have hs : rawFrame00Block4321.size=256 := beq_iff_eq.mp rawFrame00Block4321_size_checked
            have hh := of_decide_eq_true rawFrame00Block4322_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4322[255]!).singletonWord<(rawFrame00Block4323[0]!).singletonWord
            have hs : rawFrame00Block4322.size=256 := beq_iff_eq.mp rawFrame00Block4322_size_checked
            have hh := of_decide_eq_true rawFrame00Block4323_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4323[255]!).singletonWord<(rawFrame00Block4324[0]!).singletonWord
            have hs : rawFrame00Block4323.size=256 := beq_iff_eq.mp rawFrame00Block4323_size_checked
            have hh := of_decide_eq_true rawFrame00Block4324_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4324[255]!).singletonWord<(rawFrame00Block4325[0]!).singletonWord
            have hs : rawFrame00Block4324.size=256 := beq_iff_eq.mp rawFrame00Block4324_size_checked
            have hh := of_decide_eq_true rawFrame00Block4325_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4325[255]!).singletonWord<(rawFrame00Block4326[0]!).singletonWord
            have hs : rawFrame00Block4325.size=256 := beq_iff_eq.mp rawFrame00Block4325_size_checked
            have hh := of_decide_eq_true rawFrame00Block4326_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4326[255]!).singletonWord<(rawFrame00Block4327[0]!).singletonWord
            have hs : rawFrame00Block4326.size=256 := beq_iff_eq.mp rawFrame00Block4326_size_checked
            have hh := of_decide_eq_true rawFrame00Block4327_boundary_checked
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
            change (rawFrame00Block4327[255]!).singletonWord<(rawFrame00Block4328[0]!).singletonWord
            have hs : rawFrame00Block4327.size=256 := beq_iff_eq.mp rawFrame00Block4327_size_checked
            have hh := of_decide_eq_true rawFrame00Block4328_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4328[255]!).singletonWord<(rawFrame00Block4329[0]!).singletonWord
            have hs : rawFrame00Block4328.size=256 := beq_iff_eq.mp rawFrame00Block4328_size_checked
            have hh := of_decide_eq_true rawFrame00Block4329_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4329[255]!).singletonWord<(rawFrame00Block4330[0]!).singletonWord
            have hs : rawFrame00Block4329.size=256 := beq_iff_eq.mp rawFrame00Block4329_size_checked
            have hh := of_decide_eq_true rawFrame00Block4330_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4330[255]!).singletonWord<(rawFrame00Block4331[0]!).singletonWord
            have hs : rawFrame00Block4330.size=256 := beq_iff_eq.mp rawFrame00Block4330_size_checked
            have hh := of_decide_eq_true rawFrame00Block4331_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4331[255]!).singletonWord<(rawFrame00Block4332[0]!).singletonWord
            have hs : rawFrame00Block4331.size=256 := beq_iff_eq.mp rawFrame00Block4331_size_checked
            have hh := of_decide_eq_true rawFrame00Block4332_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4332[255]!).singletonWord<(rawFrame00Block4333[0]!).singletonWord
            have hs : rawFrame00Block4332.size=256 := beq_iff_eq.mp rawFrame00Block4332_size_checked
            have hh := of_decide_eq_true rawFrame00Block4333_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4333[255]!).singletonWord<(rawFrame00Block4334[0]!).singletonWord
            have hs : rawFrame00Block4333.size=256 := beq_iff_eq.mp rawFrame00Block4333_size_checked
            have hh := of_decide_eq_true rawFrame00Block4334_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4334[255]!).singletonWord<(rawFrame00Block4335[0]!).singletonWord
            have hs : rawFrame00Block4334.size=256 := beq_iff_eq.mp rawFrame00Block4334_size_checked
            have hh := of_decide_eq_true rawFrame00Block4335_boundary_checked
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
            change (rawFrame00Block4335[255]!).singletonWord<(rawFrame00Block4336[0]!).singletonWord
            have hs : rawFrame00Block4335.size=256 := beq_iff_eq.mp rawFrame00Block4335_size_checked
            have hh := of_decide_eq_true rawFrame00Block4336_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4336[255]!).singletonWord<(rawFrame00Block4337[0]!).singletonWord
            have hs : rawFrame00Block4336.size=256 := beq_iff_eq.mp rawFrame00Block4336_size_checked
            have hh := of_decide_eq_true rawFrame00Block4337_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4337[255]!).singletonWord<(rawFrame00Block4338[0]!).singletonWord
            have hs : rawFrame00Block4337.size=256 := beq_iff_eq.mp rawFrame00Block4337_size_checked
            have hh := of_decide_eq_true rawFrame00Block4338_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4338[255]!).singletonWord<(rawFrame00Block4339[0]!).singletonWord
            have hs : rawFrame00Block4338.size=256 := beq_iff_eq.mp rawFrame00Block4338_size_checked
            have hh := of_decide_eq_true rawFrame00Block4339_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4339[255]!).singletonWord<(rawFrame00Block4340[0]!).singletonWord
            have hs : rawFrame00Block4339.size=256 := beq_iff_eq.mp rawFrame00Block4339_size_checked
            have hh := of_decide_eq_true rawFrame00Block4340_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4340[255]!).singletonWord<(rawFrame00Block4341[0]!).singletonWord
            have hs : rawFrame00Block4340.size=256 := beq_iff_eq.mp rawFrame00Block4340_size_checked
            have hh := of_decide_eq_true rawFrame00Block4341_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4341[255]!).singletonWord<(rawFrame00Block4342[0]!).singletonWord
            have hs : rawFrame00Block4341.size=256 := beq_iff_eq.mp rawFrame00Block4341_size_checked
            have hh := of_decide_eq_true rawFrame00Block4342_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4342[255]!).singletonWord<(rawFrame00Block4343[0]!).singletonWord
            have hs : rawFrame00Block4342.size=256 := beq_iff_eq.mp rawFrame00Block4342_size_checked
            have hh := of_decide_eq_true rawFrame00Block4343_boundary_checked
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
            change (rawFrame00Block4343[255]!).singletonWord<(rawFrame00Block4344[0]!).singletonWord
            have hs : rawFrame00Block4343.size=256 := beq_iff_eq.mp rawFrame00Block4343_size_checked
            have hh := of_decide_eq_true rawFrame00Block4344_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4344[255]!).singletonWord<(rawFrame00Block4345[0]!).singletonWord
            have hs : rawFrame00Block4344.size=256 := beq_iff_eq.mp rawFrame00Block4344_size_checked
            have hh := of_decide_eq_true rawFrame00Block4345_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4345[255]!).singletonWord<(rawFrame00Block4346[0]!).singletonWord
            have hs : rawFrame00Block4345.size=256 := beq_iff_eq.mp rawFrame00Block4345_size_checked
            have hh := of_decide_eq_true rawFrame00Block4346_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4346[255]!).singletonWord<(rawFrame00Block4347[0]!).singletonWord
            have hs : rawFrame00Block4346.size=256 := beq_iff_eq.mp rawFrame00Block4346_size_checked
            have hh := of_decide_eq_true rawFrame00Block4347_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4347[255]!).singletonWord<(rawFrame00Block4348[0]!).singletonWord
            have hs : rawFrame00Block4347.size=256 := beq_iff_eq.mp rawFrame00Block4347_size_checked
            have hh := of_decide_eq_true rawFrame00Block4348_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4348[255]!).singletonWord<(rawFrame00Block4349[0]!).singletonWord
            have hs : rawFrame00Block4348.size=256 := beq_iff_eq.mp rawFrame00Block4348_size_checked
            have hh := of_decide_eq_true rawFrame00Block4349_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4349[255]!).singletonWord<(rawFrame00Block4350[0]!).singletonWord
            have hs : rawFrame00Block4349.size=256 := beq_iff_eq.mp rawFrame00Block4349_size_checked
            have hh := of_decide_eq_true rawFrame00Block4350_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4350[255]!).singletonWord<(rawFrame00Block4351[0]!).singletonWord
            have hs : rawFrame00Block4350.size=256 := beq_iff_eq.mp rawFrame00Block4350_size_checked
            have hh := of_decide_eq_true rawFrame00Block4351_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00135_checked
#print axioms RawPart00135_size
#print axioms RawPart00135_boundary

end TanukiP62.RawSyndromeCover.CertificateData
