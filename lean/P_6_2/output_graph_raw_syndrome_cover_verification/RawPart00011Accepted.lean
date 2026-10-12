import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00011Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part011Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part010Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00011_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00011Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0352=true
              exact rawFrame00Block0352_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0353=true
              exact rawFrame00Block0353_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0354=true
              exact rawFrame00Block0354_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0355=true
              exact rawFrame00Block0355_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0356=true
              exact rawFrame00Block0356_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0357=true
              exact rawFrame00Block0357_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0358=true
              exact rawFrame00Block0358_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0359=true
              exact rawFrame00Block0359_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0360=true
              exact rawFrame00Block0360_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0361=true
              exact rawFrame00Block0361_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0362=true
              exact rawFrame00Block0362_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0363=true
              exact rawFrame00Block0363_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0364=true
              exact rawFrame00Block0364_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0365=true
              exact rawFrame00Block0365_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0366=true
              exact rawFrame00Block0366_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0367=true
              exact rawFrame00Block0367_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0368=true
              exact rawFrame00Block0368_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0369=true
              exact rawFrame00Block0369_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0370=true
              exact rawFrame00Block0370_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0371=true
              exact rawFrame00Block0371_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0372=true
              exact rawFrame00Block0372_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0373=true
              exact rawFrame00Block0373_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0374=true
              exact rawFrame00Block0374_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0375=true
              exact rawFrame00Block0375_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0376=true
              exact rawFrame00Block0376_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0377=true
              exact rawFrame00Block0377_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0378=true
              exact rawFrame00Block0378_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0379=true
              exact rawFrame00Block0379_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0380=true
              exact rawFrame00Block0380_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0381=true
              exact rawFrame00Block0381_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0382=true
              exact rawFrame00Block0382_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0383=true
              exact rawFrame00Block0383_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00011Lookup b)=true
    rw [show rawPart00011Lookup b=#[] by simp only [rawPart00011Lookup,if_neg hc]]
    rfl

theorem RawPart00011_size (b : Nat) (hb : b<32) : (rawPart00011Lookup b).size=min 256 (1562275-256*(352+b)) := by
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
              change rawFrame00Block0352.size=min 256 (1562275-256*(352+0))
              have he : min 256 (1562275-256*(352+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0352_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0353.size=min 256 (1562275-256*(352+1))
              have he : min 256 (1562275-256*(352+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0353_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0354.size=min 256 (1562275-256*(352+2))
              have he : min 256 (1562275-256*(352+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0354_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0355.size=min 256 (1562275-256*(352+3))
              have he : min 256 (1562275-256*(352+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0355_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0356.size=min 256 (1562275-256*(352+4))
              have he : min 256 (1562275-256*(352+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0356_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0357.size=min 256 (1562275-256*(352+5))
              have he : min 256 (1562275-256*(352+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0357_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0358.size=min 256 (1562275-256*(352+6))
              have he : min 256 (1562275-256*(352+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0358_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0359.size=min 256 (1562275-256*(352+7))
              have he : min 256 (1562275-256*(352+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0359_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0360.size=min 256 (1562275-256*(352+8))
              have he : min 256 (1562275-256*(352+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0360_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0361.size=min 256 (1562275-256*(352+9))
              have he : min 256 (1562275-256*(352+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0361_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0362.size=min 256 (1562275-256*(352+10))
              have he : min 256 (1562275-256*(352+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0362_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0363.size=min 256 (1562275-256*(352+11))
              have he : min 256 (1562275-256*(352+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0363_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0364.size=min 256 (1562275-256*(352+12))
              have he : min 256 (1562275-256*(352+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0364_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0365.size=min 256 (1562275-256*(352+13))
              have he : min 256 (1562275-256*(352+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0365_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0366.size=min 256 (1562275-256*(352+14))
              have he : min 256 (1562275-256*(352+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0366_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0367.size=min 256 (1562275-256*(352+15))
              have he : min 256 (1562275-256*(352+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0367_size_checked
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
              change rawFrame00Block0368.size=min 256 (1562275-256*(352+16))
              have he : min 256 (1562275-256*(352+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0368_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0369.size=min 256 (1562275-256*(352+17))
              have he : min 256 (1562275-256*(352+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0369_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0370.size=min 256 (1562275-256*(352+18))
              have he : min 256 (1562275-256*(352+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0370_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0371.size=min 256 (1562275-256*(352+19))
              have he : min 256 (1562275-256*(352+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0371_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0372.size=min 256 (1562275-256*(352+20))
              have he : min 256 (1562275-256*(352+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0372_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0373.size=min 256 (1562275-256*(352+21))
              have he : min 256 (1562275-256*(352+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0373_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0374.size=min 256 (1562275-256*(352+22))
              have he : min 256 (1562275-256*(352+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0374_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0375.size=min 256 (1562275-256*(352+23))
              have he : min 256 (1562275-256*(352+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0375_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0376.size=min 256 (1562275-256*(352+24))
              have he : min 256 (1562275-256*(352+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0376_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0377.size=min 256 (1562275-256*(352+25))
              have he : min 256 (1562275-256*(352+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0377_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0378.size=min 256 (1562275-256*(352+26))
              have he : min 256 (1562275-256*(352+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0378_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0379.size=min 256 (1562275-256*(352+27))
              have he : min 256 (1562275-256*(352+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0379_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0380.size=min 256 (1562275-256*(352+28))
              have he : min 256 (1562275-256*(352+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0380_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0381.size=min 256 (1562275-256*(352+29))
              have he : min 256 (1562275-256*(352+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0381_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0382.size=min 256 (1562275-256*(352+30))
              have he : min 256 (1562275-256*(352+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0382_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0383.size=min 256 (1562275-256*(352+31))
              have he : min 256 (1562275-256*(352+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0383_size_checked
  ·
    have he : 1562275≤256*(352+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00011Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00011_boundary (b : Nat) (hb : b<32) (hpos : 0<352+b) (hactive : 256*(352+b)<1562275) :
    ((if b=0 then rawPart00011Previous else rawPart00011Lookup (b-1))[255]!).singletonWord <
      ((rawPart00011Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0351[255]!).singletonWord<(rawFrame00Block0352[0]!).singletonWord
            have hs : rawFrame00Block0351.size=256 := beq_iff_eq.mp rawFrame00Block0351_size_checked
            have hh := of_decide_eq_true rawFrame00Block0352_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0352[255]!).singletonWord<(rawFrame00Block0353[0]!).singletonWord
            have hs : rawFrame00Block0352.size=256 := beq_iff_eq.mp rawFrame00Block0352_size_checked
            have hh := of_decide_eq_true rawFrame00Block0353_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0353[255]!).singletonWord<(rawFrame00Block0354[0]!).singletonWord
            have hs : rawFrame00Block0353.size=256 := beq_iff_eq.mp rawFrame00Block0353_size_checked
            have hh := of_decide_eq_true rawFrame00Block0354_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0354[255]!).singletonWord<(rawFrame00Block0355[0]!).singletonWord
            have hs : rawFrame00Block0354.size=256 := beq_iff_eq.mp rawFrame00Block0354_size_checked
            have hh := of_decide_eq_true rawFrame00Block0355_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0355[255]!).singletonWord<(rawFrame00Block0356[0]!).singletonWord
            have hs : rawFrame00Block0355.size=256 := beq_iff_eq.mp rawFrame00Block0355_size_checked
            have hh := of_decide_eq_true rawFrame00Block0356_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0356[255]!).singletonWord<(rawFrame00Block0357[0]!).singletonWord
            have hs : rawFrame00Block0356.size=256 := beq_iff_eq.mp rawFrame00Block0356_size_checked
            have hh := of_decide_eq_true rawFrame00Block0357_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0357[255]!).singletonWord<(rawFrame00Block0358[0]!).singletonWord
            have hs : rawFrame00Block0357.size=256 := beq_iff_eq.mp rawFrame00Block0357_size_checked
            have hh := of_decide_eq_true rawFrame00Block0358_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0358[255]!).singletonWord<(rawFrame00Block0359[0]!).singletonWord
            have hs : rawFrame00Block0358.size=256 := beq_iff_eq.mp rawFrame00Block0358_size_checked
            have hh := of_decide_eq_true rawFrame00Block0359_boundary_checked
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
            change (rawFrame00Block0359[255]!).singletonWord<(rawFrame00Block0360[0]!).singletonWord
            have hs : rawFrame00Block0359.size=256 := beq_iff_eq.mp rawFrame00Block0359_size_checked
            have hh := of_decide_eq_true rawFrame00Block0360_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0360[255]!).singletonWord<(rawFrame00Block0361[0]!).singletonWord
            have hs : rawFrame00Block0360.size=256 := beq_iff_eq.mp rawFrame00Block0360_size_checked
            have hh := of_decide_eq_true rawFrame00Block0361_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0361[255]!).singletonWord<(rawFrame00Block0362[0]!).singletonWord
            have hs : rawFrame00Block0361.size=256 := beq_iff_eq.mp rawFrame00Block0361_size_checked
            have hh := of_decide_eq_true rawFrame00Block0362_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0362[255]!).singletonWord<(rawFrame00Block0363[0]!).singletonWord
            have hs : rawFrame00Block0362.size=256 := beq_iff_eq.mp rawFrame00Block0362_size_checked
            have hh := of_decide_eq_true rawFrame00Block0363_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0363[255]!).singletonWord<(rawFrame00Block0364[0]!).singletonWord
            have hs : rawFrame00Block0363.size=256 := beq_iff_eq.mp rawFrame00Block0363_size_checked
            have hh := of_decide_eq_true rawFrame00Block0364_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0364[255]!).singletonWord<(rawFrame00Block0365[0]!).singletonWord
            have hs : rawFrame00Block0364.size=256 := beq_iff_eq.mp rawFrame00Block0364_size_checked
            have hh := of_decide_eq_true rawFrame00Block0365_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0365[255]!).singletonWord<(rawFrame00Block0366[0]!).singletonWord
            have hs : rawFrame00Block0365.size=256 := beq_iff_eq.mp rawFrame00Block0365_size_checked
            have hh := of_decide_eq_true rawFrame00Block0366_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0366[255]!).singletonWord<(rawFrame00Block0367[0]!).singletonWord
            have hs : rawFrame00Block0366.size=256 := beq_iff_eq.mp rawFrame00Block0366_size_checked
            have hh := of_decide_eq_true rawFrame00Block0367_boundary_checked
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
            change (rawFrame00Block0367[255]!).singletonWord<(rawFrame00Block0368[0]!).singletonWord
            have hs : rawFrame00Block0367.size=256 := beq_iff_eq.mp rawFrame00Block0367_size_checked
            have hh := of_decide_eq_true rawFrame00Block0368_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0368[255]!).singletonWord<(rawFrame00Block0369[0]!).singletonWord
            have hs : rawFrame00Block0368.size=256 := beq_iff_eq.mp rawFrame00Block0368_size_checked
            have hh := of_decide_eq_true rawFrame00Block0369_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0369[255]!).singletonWord<(rawFrame00Block0370[0]!).singletonWord
            have hs : rawFrame00Block0369.size=256 := beq_iff_eq.mp rawFrame00Block0369_size_checked
            have hh := of_decide_eq_true rawFrame00Block0370_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0370[255]!).singletonWord<(rawFrame00Block0371[0]!).singletonWord
            have hs : rawFrame00Block0370.size=256 := beq_iff_eq.mp rawFrame00Block0370_size_checked
            have hh := of_decide_eq_true rawFrame00Block0371_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0371[255]!).singletonWord<(rawFrame00Block0372[0]!).singletonWord
            have hs : rawFrame00Block0371.size=256 := beq_iff_eq.mp rawFrame00Block0371_size_checked
            have hh := of_decide_eq_true rawFrame00Block0372_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0372[255]!).singletonWord<(rawFrame00Block0373[0]!).singletonWord
            have hs : rawFrame00Block0372.size=256 := beq_iff_eq.mp rawFrame00Block0372_size_checked
            have hh := of_decide_eq_true rawFrame00Block0373_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0373[255]!).singletonWord<(rawFrame00Block0374[0]!).singletonWord
            have hs : rawFrame00Block0373.size=256 := beq_iff_eq.mp rawFrame00Block0373_size_checked
            have hh := of_decide_eq_true rawFrame00Block0374_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0374[255]!).singletonWord<(rawFrame00Block0375[0]!).singletonWord
            have hs : rawFrame00Block0374.size=256 := beq_iff_eq.mp rawFrame00Block0374_size_checked
            have hh := of_decide_eq_true rawFrame00Block0375_boundary_checked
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
            change (rawFrame00Block0375[255]!).singletonWord<(rawFrame00Block0376[0]!).singletonWord
            have hs : rawFrame00Block0375.size=256 := beq_iff_eq.mp rawFrame00Block0375_size_checked
            have hh := of_decide_eq_true rawFrame00Block0376_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0376[255]!).singletonWord<(rawFrame00Block0377[0]!).singletonWord
            have hs : rawFrame00Block0376.size=256 := beq_iff_eq.mp rawFrame00Block0376_size_checked
            have hh := of_decide_eq_true rawFrame00Block0377_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0377[255]!).singletonWord<(rawFrame00Block0378[0]!).singletonWord
            have hs : rawFrame00Block0377.size=256 := beq_iff_eq.mp rawFrame00Block0377_size_checked
            have hh := of_decide_eq_true rawFrame00Block0378_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0378[255]!).singletonWord<(rawFrame00Block0379[0]!).singletonWord
            have hs : rawFrame00Block0378.size=256 := beq_iff_eq.mp rawFrame00Block0378_size_checked
            have hh := of_decide_eq_true rawFrame00Block0379_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0379[255]!).singletonWord<(rawFrame00Block0380[0]!).singletonWord
            have hs : rawFrame00Block0379.size=256 := beq_iff_eq.mp rawFrame00Block0379_size_checked
            have hh := of_decide_eq_true rawFrame00Block0380_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0380[255]!).singletonWord<(rawFrame00Block0381[0]!).singletonWord
            have hs : rawFrame00Block0380.size=256 := beq_iff_eq.mp rawFrame00Block0380_size_checked
            have hh := of_decide_eq_true rawFrame00Block0381_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0381[255]!).singletonWord<(rawFrame00Block0382[0]!).singletonWord
            have hs : rawFrame00Block0381.size=256 := beq_iff_eq.mp rawFrame00Block0381_size_checked
            have hh := of_decide_eq_true rawFrame00Block0382_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0382[255]!).singletonWord<(rawFrame00Block0383[0]!).singletonWord
            have hs : rawFrame00Block0382.size=256 := beq_iff_eq.mp rawFrame00Block0382_size_checked
            have hh := of_decide_eq_true rawFrame00Block0383_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00011_checked
#print axioms RawPart00011_size
#print axioms RawPart00011_boundary

end TanukiP62.RawSyndromeCover.CertificateData
