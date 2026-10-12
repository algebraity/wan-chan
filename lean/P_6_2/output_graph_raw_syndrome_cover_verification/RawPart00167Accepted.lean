import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00167Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part167Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part166Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00167_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00167Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5344=true
              exact rawFrame00Block5344_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5345=true
              exact rawFrame00Block5345_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5346=true
              exact rawFrame00Block5346_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5347=true
              exact rawFrame00Block5347_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5348=true
              exact rawFrame00Block5348_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5349=true
              exact rawFrame00Block5349_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5350=true
              exact rawFrame00Block5350_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5351=true
              exact rawFrame00Block5351_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5352=true
              exact rawFrame00Block5352_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5353=true
              exact rawFrame00Block5353_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5354=true
              exact rawFrame00Block5354_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5355=true
              exact rawFrame00Block5355_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5356=true
              exact rawFrame00Block5356_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5357=true
              exact rawFrame00Block5357_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5358=true
              exact rawFrame00Block5358_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5359=true
              exact rawFrame00Block5359_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5360=true
              exact rawFrame00Block5360_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5361=true
              exact rawFrame00Block5361_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5362=true
              exact rawFrame00Block5362_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5363=true
              exact rawFrame00Block5363_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5364=true
              exact rawFrame00Block5364_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5365=true
              exact rawFrame00Block5365_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5366=true
              exact rawFrame00Block5366_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5367=true
              exact rawFrame00Block5367_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5368=true
              exact rawFrame00Block5368_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5369=true
              exact rawFrame00Block5369_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5370=true
              exact rawFrame00Block5370_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5371=true
              exact rawFrame00Block5371_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5372=true
              exact rawFrame00Block5372_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5373=true
              exact rawFrame00Block5373_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5374=true
              exact rawFrame00Block5374_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5375=true
              exact rawFrame00Block5375_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00167Lookup b)=true
    rw [show rawPart00167Lookup b=#[] by simp only [rawPart00167Lookup,if_neg hc]]
    rfl

theorem RawPart00167_size (b : Nat) (hb : b<32) : (rawPart00167Lookup b).size=min 256 (1562275-256*(5344+b)) := by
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
              change rawFrame00Block5344.size=min 256 (1562275-256*(5344+0))
              have he : min 256 (1562275-256*(5344+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5344_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5345.size=min 256 (1562275-256*(5344+1))
              have he : min 256 (1562275-256*(5344+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5345_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5346.size=min 256 (1562275-256*(5344+2))
              have he : min 256 (1562275-256*(5344+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5346_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5347.size=min 256 (1562275-256*(5344+3))
              have he : min 256 (1562275-256*(5344+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5347_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5348.size=min 256 (1562275-256*(5344+4))
              have he : min 256 (1562275-256*(5344+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5348_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5349.size=min 256 (1562275-256*(5344+5))
              have he : min 256 (1562275-256*(5344+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5349_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5350.size=min 256 (1562275-256*(5344+6))
              have he : min 256 (1562275-256*(5344+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5350_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5351.size=min 256 (1562275-256*(5344+7))
              have he : min 256 (1562275-256*(5344+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5351_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5352.size=min 256 (1562275-256*(5344+8))
              have he : min 256 (1562275-256*(5344+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5352_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5353.size=min 256 (1562275-256*(5344+9))
              have he : min 256 (1562275-256*(5344+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5353_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5354.size=min 256 (1562275-256*(5344+10))
              have he : min 256 (1562275-256*(5344+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5354_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5355.size=min 256 (1562275-256*(5344+11))
              have he : min 256 (1562275-256*(5344+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5355_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5356.size=min 256 (1562275-256*(5344+12))
              have he : min 256 (1562275-256*(5344+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5356_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5357.size=min 256 (1562275-256*(5344+13))
              have he : min 256 (1562275-256*(5344+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5357_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5358.size=min 256 (1562275-256*(5344+14))
              have he : min 256 (1562275-256*(5344+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5358_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5359.size=min 256 (1562275-256*(5344+15))
              have he : min 256 (1562275-256*(5344+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5359_size_checked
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
              change rawFrame00Block5360.size=min 256 (1562275-256*(5344+16))
              have he : min 256 (1562275-256*(5344+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5360_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5361.size=min 256 (1562275-256*(5344+17))
              have he : min 256 (1562275-256*(5344+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5361_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5362.size=min 256 (1562275-256*(5344+18))
              have he : min 256 (1562275-256*(5344+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5362_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5363.size=min 256 (1562275-256*(5344+19))
              have he : min 256 (1562275-256*(5344+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5363_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5364.size=min 256 (1562275-256*(5344+20))
              have he : min 256 (1562275-256*(5344+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5364_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5365.size=min 256 (1562275-256*(5344+21))
              have he : min 256 (1562275-256*(5344+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5365_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5366.size=min 256 (1562275-256*(5344+22))
              have he : min 256 (1562275-256*(5344+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5366_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5367.size=min 256 (1562275-256*(5344+23))
              have he : min 256 (1562275-256*(5344+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5367_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5368.size=min 256 (1562275-256*(5344+24))
              have he : min 256 (1562275-256*(5344+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5368_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5369.size=min 256 (1562275-256*(5344+25))
              have he : min 256 (1562275-256*(5344+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5369_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5370.size=min 256 (1562275-256*(5344+26))
              have he : min 256 (1562275-256*(5344+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5370_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5371.size=min 256 (1562275-256*(5344+27))
              have he : min 256 (1562275-256*(5344+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5371_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5372.size=min 256 (1562275-256*(5344+28))
              have he : min 256 (1562275-256*(5344+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5372_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5373.size=min 256 (1562275-256*(5344+29))
              have he : min 256 (1562275-256*(5344+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5373_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5374.size=min 256 (1562275-256*(5344+30))
              have he : min 256 (1562275-256*(5344+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5374_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5375.size=min 256 (1562275-256*(5344+31))
              have he : min 256 (1562275-256*(5344+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5375_size_checked
  ·
    have he : 1562275≤256*(5344+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00167Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00167_boundary (b : Nat) (hb : b<32) (hpos : 0<5344+b) (hactive : 256*(5344+b)<1562275) :
    ((if b=0 then rawPart00167Previous else rawPart00167Lookup (b-1))[255]!).singletonWord <
      ((rawPart00167Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5343[255]!).singletonWord<(rawFrame00Block5344[0]!).singletonWord
            have hs : rawFrame00Block5343.size=256 := beq_iff_eq.mp rawFrame00Block5343_size_checked
            have hh := of_decide_eq_true rawFrame00Block5344_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5344[255]!).singletonWord<(rawFrame00Block5345[0]!).singletonWord
            have hs : rawFrame00Block5344.size=256 := beq_iff_eq.mp rawFrame00Block5344_size_checked
            have hh := of_decide_eq_true rawFrame00Block5345_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5345[255]!).singletonWord<(rawFrame00Block5346[0]!).singletonWord
            have hs : rawFrame00Block5345.size=256 := beq_iff_eq.mp rawFrame00Block5345_size_checked
            have hh := of_decide_eq_true rawFrame00Block5346_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5346[255]!).singletonWord<(rawFrame00Block5347[0]!).singletonWord
            have hs : rawFrame00Block5346.size=256 := beq_iff_eq.mp rawFrame00Block5346_size_checked
            have hh := of_decide_eq_true rawFrame00Block5347_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5347[255]!).singletonWord<(rawFrame00Block5348[0]!).singletonWord
            have hs : rawFrame00Block5347.size=256 := beq_iff_eq.mp rawFrame00Block5347_size_checked
            have hh := of_decide_eq_true rawFrame00Block5348_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5348[255]!).singletonWord<(rawFrame00Block5349[0]!).singletonWord
            have hs : rawFrame00Block5348.size=256 := beq_iff_eq.mp rawFrame00Block5348_size_checked
            have hh := of_decide_eq_true rawFrame00Block5349_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5349[255]!).singletonWord<(rawFrame00Block5350[0]!).singletonWord
            have hs : rawFrame00Block5349.size=256 := beq_iff_eq.mp rawFrame00Block5349_size_checked
            have hh := of_decide_eq_true rawFrame00Block5350_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5350[255]!).singletonWord<(rawFrame00Block5351[0]!).singletonWord
            have hs : rawFrame00Block5350.size=256 := beq_iff_eq.mp rawFrame00Block5350_size_checked
            have hh := of_decide_eq_true rawFrame00Block5351_boundary_checked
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
            change (rawFrame00Block5351[255]!).singletonWord<(rawFrame00Block5352[0]!).singletonWord
            have hs : rawFrame00Block5351.size=256 := beq_iff_eq.mp rawFrame00Block5351_size_checked
            have hh := of_decide_eq_true rawFrame00Block5352_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5352[255]!).singletonWord<(rawFrame00Block5353[0]!).singletonWord
            have hs : rawFrame00Block5352.size=256 := beq_iff_eq.mp rawFrame00Block5352_size_checked
            have hh := of_decide_eq_true rawFrame00Block5353_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5353[255]!).singletonWord<(rawFrame00Block5354[0]!).singletonWord
            have hs : rawFrame00Block5353.size=256 := beq_iff_eq.mp rawFrame00Block5353_size_checked
            have hh := of_decide_eq_true rawFrame00Block5354_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5354[255]!).singletonWord<(rawFrame00Block5355[0]!).singletonWord
            have hs : rawFrame00Block5354.size=256 := beq_iff_eq.mp rawFrame00Block5354_size_checked
            have hh := of_decide_eq_true rawFrame00Block5355_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5355[255]!).singletonWord<(rawFrame00Block5356[0]!).singletonWord
            have hs : rawFrame00Block5355.size=256 := beq_iff_eq.mp rawFrame00Block5355_size_checked
            have hh := of_decide_eq_true rawFrame00Block5356_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5356[255]!).singletonWord<(rawFrame00Block5357[0]!).singletonWord
            have hs : rawFrame00Block5356.size=256 := beq_iff_eq.mp rawFrame00Block5356_size_checked
            have hh := of_decide_eq_true rawFrame00Block5357_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5357[255]!).singletonWord<(rawFrame00Block5358[0]!).singletonWord
            have hs : rawFrame00Block5357.size=256 := beq_iff_eq.mp rawFrame00Block5357_size_checked
            have hh := of_decide_eq_true rawFrame00Block5358_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5358[255]!).singletonWord<(rawFrame00Block5359[0]!).singletonWord
            have hs : rawFrame00Block5358.size=256 := beq_iff_eq.mp rawFrame00Block5358_size_checked
            have hh := of_decide_eq_true rawFrame00Block5359_boundary_checked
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
            change (rawFrame00Block5359[255]!).singletonWord<(rawFrame00Block5360[0]!).singletonWord
            have hs : rawFrame00Block5359.size=256 := beq_iff_eq.mp rawFrame00Block5359_size_checked
            have hh := of_decide_eq_true rawFrame00Block5360_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5360[255]!).singletonWord<(rawFrame00Block5361[0]!).singletonWord
            have hs : rawFrame00Block5360.size=256 := beq_iff_eq.mp rawFrame00Block5360_size_checked
            have hh := of_decide_eq_true rawFrame00Block5361_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5361[255]!).singletonWord<(rawFrame00Block5362[0]!).singletonWord
            have hs : rawFrame00Block5361.size=256 := beq_iff_eq.mp rawFrame00Block5361_size_checked
            have hh := of_decide_eq_true rawFrame00Block5362_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5362[255]!).singletonWord<(rawFrame00Block5363[0]!).singletonWord
            have hs : rawFrame00Block5362.size=256 := beq_iff_eq.mp rawFrame00Block5362_size_checked
            have hh := of_decide_eq_true rawFrame00Block5363_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5363[255]!).singletonWord<(rawFrame00Block5364[0]!).singletonWord
            have hs : rawFrame00Block5363.size=256 := beq_iff_eq.mp rawFrame00Block5363_size_checked
            have hh := of_decide_eq_true rawFrame00Block5364_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5364[255]!).singletonWord<(rawFrame00Block5365[0]!).singletonWord
            have hs : rawFrame00Block5364.size=256 := beq_iff_eq.mp rawFrame00Block5364_size_checked
            have hh := of_decide_eq_true rawFrame00Block5365_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5365[255]!).singletonWord<(rawFrame00Block5366[0]!).singletonWord
            have hs : rawFrame00Block5365.size=256 := beq_iff_eq.mp rawFrame00Block5365_size_checked
            have hh := of_decide_eq_true rawFrame00Block5366_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5366[255]!).singletonWord<(rawFrame00Block5367[0]!).singletonWord
            have hs : rawFrame00Block5366.size=256 := beq_iff_eq.mp rawFrame00Block5366_size_checked
            have hh := of_decide_eq_true rawFrame00Block5367_boundary_checked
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
            change (rawFrame00Block5367[255]!).singletonWord<(rawFrame00Block5368[0]!).singletonWord
            have hs : rawFrame00Block5367.size=256 := beq_iff_eq.mp rawFrame00Block5367_size_checked
            have hh := of_decide_eq_true rawFrame00Block5368_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5368[255]!).singletonWord<(rawFrame00Block5369[0]!).singletonWord
            have hs : rawFrame00Block5368.size=256 := beq_iff_eq.mp rawFrame00Block5368_size_checked
            have hh := of_decide_eq_true rawFrame00Block5369_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5369[255]!).singletonWord<(rawFrame00Block5370[0]!).singletonWord
            have hs : rawFrame00Block5369.size=256 := beq_iff_eq.mp rawFrame00Block5369_size_checked
            have hh := of_decide_eq_true rawFrame00Block5370_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5370[255]!).singletonWord<(rawFrame00Block5371[0]!).singletonWord
            have hs : rawFrame00Block5370.size=256 := beq_iff_eq.mp rawFrame00Block5370_size_checked
            have hh := of_decide_eq_true rawFrame00Block5371_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5371[255]!).singletonWord<(rawFrame00Block5372[0]!).singletonWord
            have hs : rawFrame00Block5371.size=256 := beq_iff_eq.mp rawFrame00Block5371_size_checked
            have hh := of_decide_eq_true rawFrame00Block5372_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5372[255]!).singletonWord<(rawFrame00Block5373[0]!).singletonWord
            have hs : rawFrame00Block5372.size=256 := beq_iff_eq.mp rawFrame00Block5372_size_checked
            have hh := of_decide_eq_true rawFrame00Block5373_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5373[255]!).singletonWord<(rawFrame00Block5374[0]!).singletonWord
            have hs : rawFrame00Block5373.size=256 := beq_iff_eq.mp rawFrame00Block5373_size_checked
            have hh := of_decide_eq_true rawFrame00Block5374_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5374[255]!).singletonWord<(rawFrame00Block5375[0]!).singletonWord
            have hs : rawFrame00Block5374.size=256 := beq_iff_eq.mp rawFrame00Block5374_size_checked
            have hh := of_decide_eq_true rawFrame00Block5375_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00167_checked
#print axioms RawPart00167_size
#print axioms RawPart00167_boundary

end TanukiP62.RawSyndromeCover.CertificateData
