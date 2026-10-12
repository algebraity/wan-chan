import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00136Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part136Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part135Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00136_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00136Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4352=true
              exact rawFrame00Block4352_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4353=true
              exact rawFrame00Block4353_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4354=true
              exact rawFrame00Block4354_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4355=true
              exact rawFrame00Block4355_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4356=true
              exact rawFrame00Block4356_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4357=true
              exact rawFrame00Block4357_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4358=true
              exact rawFrame00Block4358_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4359=true
              exact rawFrame00Block4359_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4360=true
              exact rawFrame00Block4360_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4361=true
              exact rawFrame00Block4361_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4362=true
              exact rawFrame00Block4362_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4363=true
              exact rawFrame00Block4363_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4364=true
              exact rawFrame00Block4364_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4365=true
              exact rawFrame00Block4365_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4366=true
              exact rawFrame00Block4366_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4367=true
              exact rawFrame00Block4367_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4368=true
              exact rawFrame00Block4368_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4369=true
              exact rawFrame00Block4369_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4370=true
              exact rawFrame00Block4370_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4371=true
              exact rawFrame00Block4371_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4372=true
              exact rawFrame00Block4372_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4373=true
              exact rawFrame00Block4373_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4374=true
              exact rawFrame00Block4374_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4375=true
              exact rawFrame00Block4375_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4376=true
              exact rawFrame00Block4376_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4377=true
              exact rawFrame00Block4377_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4378=true
              exact rawFrame00Block4378_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4379=true
              exact rawFrame00Block4379_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4380=true
              exact rawFrame00Block4380_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4381=true
              exact rawFrame00Block4381_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4382=true
              exact rawFrame00Block4382_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4383=true
              exact rawFrame00Block4383_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00136Lookup b)=true
    rw [show rawPart00136Lookup b=#[] by simp only [rawPart00136Lookup,if_neg hc]]
    rfl

theorem RawPart00136_size (b : Nat) (hb : b<32) : (rawPart00136Lookup b).size=min 256 (1562275-256*(4352+b)) := by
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
              change rawFrame00Block4352.size=min 256 (1562275-256*(4352+0))
              have he : min 256 (1562275-256*(4352+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4352_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4353.size=min 256 (1562275-256*(4352+1))
              have he : min 256 (1562275-256*(4352+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4353_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4354.size=min 256 (1562275-256*(4352+2))
              have he : min 256 (1562275-256*(4352+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4354_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4355.size=min 256 (1562275-256*(4352+3))
              have he : min 256 (1562275-256*(4352+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4355_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4356.size=min 256 (1562275-256*(4352+4))
              have he : min 256 (1562275-256*(4352+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4356_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4357.size=min 256 (1562275-256*(4352+5))
              have he : min 256 (1562275-256*(4352+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4357_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4358.size=min 256 (1562275-256*(4352+6))
              have he : min 256 (1562275-256*(4352+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4358_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4359.size=min 256 (1562275-256*(4352+7))
              have he : min 256 (1562275-256*(4352+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4359_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4360.size=min 256 (1562275-256*(4352+8))
              have he : min 256 (1562275-256*(4352+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4360_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4361.size=min 256 (1562275-256*(4352+9))
              have he : min 256 (1562275-256*(4352+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4361_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4362.size=min 256 (1562275-256*(4352+10))
              have he : min 256 (1562275-256*(4352+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4362_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4363.size=min 256 (1562275-256*(4352+11))
              have he : min 256 (1562275-256*(4352+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4363_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4364.size=min 256 (1562275-256*(4352+12))
              have he : min 256 (1562275-256*(4352+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4364_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4365.size=min 256 (1562275-256*(4352+13))
              have he : min 256 (1562275-256*(4352+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4365_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4366.size=min 256 (1562275-256*(4352+14))
              have he : min 256 (1562275-256*(4352+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4366_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4367.size=min 256 (1562275-256*(4352+15))
              have he : min 256 (1562275-256*(4352+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4367_size_checked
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
              change rawFrame00Block4368.size=min 256 (1562275-256*(4352+16))
              have he : min 256 (1562275-256*(4352+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4368_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4369.size=min 256 (1562275-256*(4352+17))
              have he : min 256 (1562275-256*(4352+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4369_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4370.size=min 256 (1562275-256*(4352+18))
              have he : min 256 (1562275-256*(4352+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4370_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4371.size=min 256 (1562275-256*(4352+19))
              have he : min 256 (1562275-256*(4352+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4371_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4372.size=min 256 (1562275-256*(4352+20))
              have he : min 256 (1562275-256*(4352+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4372_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4373.size=min 256 (1562275-256*(4352+21))
              have he : min 256 (1562275-256*(4352+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4373_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4374.size=min 256 (1562275-256*(4352+22))
              have he : min 256 (1562275-256*(4352+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4374_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4375.size=min 256 (1562275-256*(4352+23))
              have he : min 256 (1562275-256*(4352+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4375_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4376.size=min 256 (1562275-256*(4352+24))
              have he : min 256 (1562275-256*(4352+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4376_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4377.size=min 256 (1562275-256*(4352+25))
              have he : min 256 (1562275-256*(4352+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4377_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4378.size=min 256 (1562275-256*(4352+26))
              have he : min 256 (1562275-256*(4352+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4378_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4379.size=min 256 (1562275-256*(4352+27))
              have he : min 256 (1562275-256*(4352+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4379_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4380.size=min 256 (1562275-256*(4352+28))
              have he : min 256 (1562275-256*(4352+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4380_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4381.size=min 256 (1562275-256*(4352+29))
              have he : min 256 (1562275-256*(4352+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4381_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4382.size=min 256 (1562275-256*(4352+30))
              have he : min 256 (1562275-256*(4352+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4382_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4383.size=min 256 (1562275-256*(4352+31))
              have he : min 256 (1562275-256*(4352+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4383_size_checked
  ·
    have he : 1562275≤256*(4352+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00136Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00136_boundary (b : Nat) (hb : b<32) (hpos : 0<4352+b) (hactive : 256*(4352+b)<1562275) :
    ((if b=0 then rawPart00136Previous else rawPart00136Lookup (b-1))[255]!).singletonWord <
      ((rawPart00136Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4351[255]!).singletonWord<(rawFrame00Block4352[0]!).singletonWord
            have hs : rawFrame00Block4351.size=256 := beq_iff_eq.mp rawFrame00Block4351_size_checked
            have hh := of_decide_eq_true rawFrame00Block4352_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4352[255]!).singletonWord<(rawFrame00Block4353[0]!).singletonWord
            have hs : rawFrame00Block4352.size=256 := beq_iff_eq.mp rawFrame00Block4352_size_checked
            have hh := of_decide_eq_true rawFrame00Block4353_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4353[255]!).singletonWord<(rawFrame00Block4354[0]!).singletonWord
            have hs : rawFrame00Block4353.size=256 := beq_iff_eq.mp rawFrame00Block4353_size_checked
            have hh := of_decide_eq_true rawFrame00Block4354_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4354[255]!).singletonWord<(rawFrame00Block4355[0]!).singletonWord
            have hs : rawFrame00Block4354.size=256 := beq_iff_eq.mp rawFrame00Block4354_size_checked
            have hh := of_decide_eq_true rawFrame00Block4355_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4355[255]!).singletonWord<(rawFrame00Block4356[0]!).singletonWord
            have hs : rawFrame00Block4355.size=256 := beq_iff_eq.mp rawFrame00Block4355_size_checked
            have hh := of_decide_eq_true rawFrame00Block4356_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4356[255]!).singletonWord<(rawFrame00Block4357[0]!).singletonWord
            have hs : rawFrame00Block4356.size=256 := beq_iff_eq.mp rawFrame00Block4356_size_checked
            have hh := of_decide_eq_true rawFrame00Block4357_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4357[255]!).singletonWord<(rawFrame00Block4358[0]!).singletonWord
            have hs : rawFrame00Block4357.size=256 := beq_iff_eq.mp rawFrame00Block4357_size_checked
            have hh := of_decide_eq_true rawFrame00Block4358_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4358[255]!).singletonWord<(rawFrame00Block4359[0]!).singletonWord
            have hs : rawFrame00Block4358.size=256 := beq_iff_eq.mp rawFrame00Block4358_size_checked
            have hh := of_decide_eq_true rawFrame00Block4359_boundary_checked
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
            change (rawFrame00Block4359[255]!).singletonWord<(rawFrame00Block4360[0]!).singletonWord
            have hs : rawFrame00Block4359.size=256 := beq_iff_eq.mp rawFrame00Block4359_size_checked
            have hh := of_decide_eq_true rawFrame00Block4360_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4360[255]!).singletonWord<(rawFrame00Block4361[0]!).singletonWord
            have hs : rawFrame00Block4360.size=256 := beq_iff_eq.mp rawFrame00Block4360_size_checked
            have hh := of_decide_eq_true rawFrame00Block4361_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4361[255]!).singletonWord<(rawFrame00Block4362[0]!).singletonWord
            have hs : rawFrame00Block4361.size=256 := beq_iff_eq.mp rawFrame00Block4361_size_checked
            have hh := of_decide_eq_true rawFrame00Block4362_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4362[255]!).singletonWord<(rawFrame00Block4363[0]!).singletonWord
            have hs : rawFrame00Block4362.size=256 := beq_iff_eq.mp rawFrame00Block4362_size_checked
            have hh := of_decide_eq_true rawFrame00Block4363_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4363[255]!).singletonWord<(rawFrame00Block4364[0]!).singletonWord
            have hs : rawFrame00Block4363.size=256 := beq_iff_eq.mp rawFrame00Block4363_size_checked
            have hh := of_decide_eq_true rawFrame00Block4364_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4364[255]!).singletonWord<(rawFrame00Block4365[0]!).singletonWord
            have hs : rawFrame00Block4364.size=256 := beq_iff_eq.mp rawFrame00Block4364_size_checked
            have hh := of_decide_eq_true rawFrame00Block4365_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4365[255]!).singletonWord<(rawFrame00Block4366[0]!).singletonWord
            have hs : rawFrame00Block4365.size=256 := beq_iff_eq.mp rawFrame00Block4365_size_checked
            have hh := of_decide_eq_true rawFrame00Block4366_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4366[255]!).singletonWord<(rawFrame00Block4367[0]!).singletonWord
            have hs : rawFrame00Block4366.size=256 := beq_iff_eq.mp rawFrame00Block4366_size_checked
            have hh := of_decide_eq_true rawFrame00Block4367_boundary_checked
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
            change (rawFrame00Block4367[255]!).singletonWord<(rawFrame00Block4368[0]!).singletonWord
            have hs : rawFrame00Block4367.size=256 := beq_iff_eq.mp rawFrame00Block4367_size_checked
            have hh := of_decide_eq_true rawFrame00Block4368_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4368[255]!).singletonWord<(rawFrame00Block4369[0]!).singletonWord
            have hs : rawFrame00Block4368.size=256 := beq_iff_eq.mp rawFrame00Block4368_size_checked
            have hh := of_decide_eq_true rawFrame00Block4369_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4369[255]!).singletonWord<(rawFrame00Block4370[0]!).singletonWord
            have hs : rawFrame00Block4369.size=256 := beq_iff_eq.mp rawFrame00Block4369_size_checked
            have hh := of_decide_eq_true rawFrame00Block4370_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4370[255]!).singletonWord<(rawFrame00Block4371[0]!).singletonWord
            have hs : rawFrame00Block4370.size=256 := beq_iff_eq.mp rawFrame00Block4370_size_checked
            have hh := of_decide_eq_true rawFrame00Block4371_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4371[255]!).singletonWord<(rawFrame00Block4372[0]!).singletonWord
            have hs : rawFrame00Block4371.size=256 := beq_iff_eq.mp rawFrame00Block4371_size_checked
            have hh := of_decide_eq_true rawFrame00Block4372_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4372[255]!).singletonWord<(rawFrame00Block4373[0]!).singletonWord
            have hs : rawFrame00Block4372.size=256 := beq_iff_eq.mp rawFrame00Block4372_size_checked
            have hh := of_decide_eq_true rawFrame00Block4373_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4373[255]!).singletonWord<(rawFrame00Block4374[0]!).singletonWord
            have hs : rawFrame00Block4373.size=256 := beq_iff_eq.mp rawFrame00Block4373_size_checked
            have hh := of_decide_eq_true rawFrame00Block4374_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4374[255]!).singletonWord<(rawFrame00Block4375[0]!).singletonWord
            have hs : rawFrame00Block4374.size=256 := beq_iff_eq.mp rawFrame00Block4374_size_checked
            have hh := of_decide_eq_true rawFrame00Block4375_boundary_checked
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
            change (rawFrame00Block4375[255]!).singletonWord<(rawFrame00Block4376[0]!).singletonWord
            have hs : rawFrame00Block4375.size=256 := beq_iff_eq.mp rawFrame00Block4375_size_checked
            have hh := of_decide_eq_true rawFrame00Block4376_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4376[255]!).singletonWord<(rawFrame00Block4377[0]!).singletonWord
            have hs : rawFrame00Block4376.size=256 := beq_iff_eq.mp rawFrame00Block4376_size_checked
            have hh := of_decide_eq_true rawFrame00Block4377_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4377[255]!).singletonWord<(rawFrame00Block4378[0]!).singletonWord
            have hs : rawFrame00Block4377.size=256 := beq_iff_eq.mp rawFrame00Block4377_size_checked
            have hh := of_decide_eq_true rawFrame00Block4378_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4378[255]!).singletonWord<(rawFrame00Block4379[0]!).singletonWord
            have hs : rawFrame00Block4378.size=256 := beq_iff_eq.mp rawFrame00Block4378_size_checked
            have hh := of_decide_eq_true rawFrame00Block4379_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4379[255]!).singletonWord<(rawFrame00Block4380[0]!).singletonWord
            have hs : rawFrame00Block4379.size=256 := beq_iff_eq.mp rawFrame00Block4379_size_checked
            have hh := of_decide_eq_true rawFrame00Block4380_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4380[255]!).singletonWord<(rawFrame00Block4381[0]!).singletonWord
            have hs : rawFrame00Block4380.size=256 := beq_iff_eq.mp rawFrame00Block4380_size_checked
            have hh := of_decide_eq_true rawFrame00Block4381_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4381[255]!).singletonWord<(rawFrame00Block4382[0]!).singletonWord
            have hs : rawFrame00Block4381.size=256 := beq_iff_eq.mp rawFrame00Block4381_size_checked
            have hh := of_decide_eq_true rawFrame00Block4382_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4382[255]!).singletonWord<(rawFrame00Block4383[0]!).singletonWord
            have hs : rawFrame00Block4382.size=256 := beq_iff_eq.mp rawFrame00Block4382_size_checked
            have hh := of_decide_eq_true rawFrame00Block4383_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00136_checked
#print axioms RawPart00136_size
#print axioms RawPart00136_boundary

end TanukiP62.RawSyndromeCover.CertificateData
