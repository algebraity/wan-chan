import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00026Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part026Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part025Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00026_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00026Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0832=true
              exact rawFrame00Block0832_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0833=true
              exact rawFrame00Block0833_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0834=true
              exact rawFrame00Block0834_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0835=true
              exact rawFrame00Block0835_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0836=true
              exact rawFrame00Block0836_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0837=true
              exact rawFrame00Block0837_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0838=true
              exact rawFrame00Block0838_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0839=true
              exact rawFrame00Block0839_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0840=true
              exact rawFrame00Block0840_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0841=true
              exact rawFrame00Block0841_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0842=true
              exact rawFrame00Block0842_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0843=true
              exact rawFrame00Block0843_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0844=true
              exact rawFrame00Block0844_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0845=true
              exact rawFrame00Block0845_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0846=true
              exact rawFrame00Block0846_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0847=true
              exact rawFrame00Block0847_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0848=true
              exact rawFrame00Block0848_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0849=true
              exact rawFrame00Block0849_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0850=true
              exact rawFrame00Block0850_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0851=true
              exact rawFrame00Block0851_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0852=true
              exact rawFrame00Block0852_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0853=true
              exact rawFrame00Block0853_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0854=true
              exact rawFrame00Block0854_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0855=true
              exact rawFrame00Block0855_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0856=true
              exact rawFrame00Block0856_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0857=true
              exact rawFrame00Block0857_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0858=true
              exact rawFrame00Block0858_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0859=true
              exact rawFrame00Block0859_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0860=true
              exact rawFrame00Block0860_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0861=true
              exact rawFrame00Block0861_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0862=true
              exact rawFrame00Block0862_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0863=true
              exact rawFrame00Block0863_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00026Lookup b)=true
    rw [show rawPart00026Lookup b=#[] by simp only [rawPart00026Lookup,if_neg hc]]
    rfl

theorem RawPart00026_size (b : Nat) (hb : b<32) : (rawPart00026Lookup b).size=min 256 (1562275-256*(832+b)) := by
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
              change rawFrame00Block0832.size=min 256 (1562275-256*(832+0))
              have he : min 256 (1562275-256*(832+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0832_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0833.size=min 256 (1562275-256*(832+1))
              have he : min 256 (1562275-256*(832+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0833_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0834.size=min 256 (1562275-256*(832+2))
              have he : min 256 (1562275-256*(832+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0834_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0835.size=min 256 (1562275-256*(832+3))
              have he : min 256 (1562275-256*(832+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0835_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0836.size=min 256 (1562275-256*(832+4))
              have he : min 256 (1562275-256*(832+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0836_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0837.size=min 256 (1562275-256*(832+5))
              have he : min 256 (1562275-256*(832+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0837_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0838.size=min 256 (1562275-256*(832+6))
              have he : min 256 (1562275-256*(832+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0838_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0839.size=min 256 (1562275-256*(832+7))
              have he : min 256 (1562275-256*(832+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0839_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0840.size=min 256 (1562275-256*(832+8))
              have he : min 256 (1562275-256*(832+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0840_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0841.size=min 256 (1562275-256*(832+9))
              have he : min 256 (1562275-256*(832+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0841_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0842.size=min 256 (1562275-256*(832+10))
              have he : min 256 (1562275-256*(832+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0842_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0843.size=min 256 (1562275-256*(832+11))
              have he : min 256 (1562275-256*(832+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0843_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0844.size=min 256 (1562275-256*(832+12))
              have he : min 256 (1562275-256*(832+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0844_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0845.size=min 256 (1562275-256*(832+13))
              have he : min 256 (1562275-256*(832+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0845_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0846.size=min 256 (1562275-256*(832+14))
              have he : min 256 (1562275-256*(832+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0846_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0847.size=min 256 (1562275-256*(832+15))
              have he : min 256 (1562275-256*(832+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0847_size_checked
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
              change rawFrame00Block0848.size=min 256 (1562275-256*(832+16))
              have he : min 256 (1562275-256*(832+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0848_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0849.size=min 256 (1562275-256*(832+17))
              have he : min 256 (1562275-256*(832+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0849_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0850.size=min 256 (1562275-256*(832+18))
              have he : min 256 (1562275-256*(832+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0850_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0851.size=min 256 (1562275-256*(832+19))
              have he : min 256 (1562275-256*(832+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0851_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0852.size=min 256 (1562275-256*(832+20))
              have he : min 256 (1562275-256*(832+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0852_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0853.size=min 256 (1562275-256*(832+21))
              have he : min 256 (1562275-256*(832+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0853_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0854.size=min 256 (1562275-256*(832+22))
              have he : min 256 (1562275-256*(832+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0854_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0855.size=min 256 (1562275-256*(832+23))
              have he : min 256 (1562275-256*(832+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0855_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0856.size=min 256 (1562275-256*(832+24))
              have he : min 256 (1562275-256*(832+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0856_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0857.size=min 256 (1562275-256*(832+25))
              have he : min 256 (1562275-256*(832+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0857_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0858.size=min 256 (1562275-256*(832+26))
              have he : min 256 (1562275-256*(832+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0858_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0859.size=min 256 (1562275-256*(832+27))
              have he : min 256 (1562275-256*(832+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0859_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0860.size=min 256 (1562275-256*(832+28))
              have he : min 256 (1562275-256*(832+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0860_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0861.size=min 256 (1562275-256*(832+29))
              have he : min 256 (1562275-256*(832+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0861_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0862.size=min 256 (1562275-256*(832+30))
              have he : min 256 (1562275-256*(832+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0862_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0863.size=min 256 (1562275-256*(832+31))
              have he : min 256 (1562275-256*(832+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0863_size_checked
  ·
    have he : 1562275≤256*(832+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00026Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00026_boundary (b : Nat) (hb : b<32) (hpos : 0<832+b) (hactive : 256*(832+b)<1562275) :
    ((if b=0 then rawPart00026Previous else rawPart00026Lookup (b-1))[255]!).singletonWord <
      ((rawPart00026Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0831[255]!).singletonWord<(rawFrame00Block0832[0]!).singletonWord
            have hs : rawFrame00Block0831.size=256 := beq_iff_eq.mp rawFrame00Block0831_size_checked
            have hh := of_decide_eq_true rawFrame00Block0832_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0832[255]!).singletonWord<(rawFrame00Block0833[0]!).singletonWord
            have hs : rawFrame00Block0832.size=256 := beq_iff_eq.mp rawFrame00Block0832_size_checked
            have hh := of_decide_eq_true rawFrame00Block0833_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0833[255]!).singletonWord<(rawFrame00Block0834[0]!).singletonWord
            have hs : rawFrame00Block0833.size=256 := beq_iff_eq.mp rawFrame00Block0833_size_checked
            have hh := of_decide_eq_true rawFrame00Block0834_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0834[255]!).singletonWord<(rawFrame00Block0835[0]!).singletonWord
            have hs : rawFrame00Block0834.size=256 := beq_iff_eq.mp rawFrame00Block0834_size_checked
            have hh := of_decide_eq_true rawFrame00Block0835_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0835[255]!).singletonWord<(rawFrame00Block0836[0]!).singletonWord
            have hs : rawFrame00Block0835.size=256 := beq_iff_eq.mp rawFrame00Block0835_size_checked
            have hh := of_decide_eq_true rawFrame00Block0836_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0836[255]!).singletonWord<(rawFrame00Block0837[0]!).singletonWord
            have hs : rawFrame00Block0836.size=256 := beq_iff_eq.mp rawFrame00Block0836_size_checked
            have hh := of_decide_eq_true rawFrame00Block0837_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0837[255]!).singletonWord<(rawFrame00Block0838[0]!).singletonWord
            have hs : rawFrame00Block0837.size=256 := beq_iff_eq.mp rawFrame00Block0837_size_checked
            have hh := of_decide_eq_true rawFrame00Block0838_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0838[255]!).singletonWord<(rawFrame00Block0839[0]!).singletonWord
            have hs : rawFrame00Block0838.size=256 := beq_iff_eq.mp rawFrame00Block0838_size_checked
            have hh := of_decide_eq_true rawFrame00Block0839_boundary_checked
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
            change (rawFrame00Block0839[255]!).singletonWord<(rawFrame00Block0840[0]!).singletonWord
            have hs : rawFrame00Block0839.size=256 := beq_iff_eq.mp rawFrame00Block0839_size_checked
            have hh := of_decide_eq_true rawFrame00Block0840_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0840[255]!).singletonWord<(rawFrame00Block0841[0]!).singletonWord
            have hs : rawFrame00Block0840.size=256 := beq_iff_eq.mp rawFrame00Block0840_size_checked
            have hh := of_decide_eq_true rawFrame00Block0841_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0841[255]!).singletonWord<(rawFrame00Block0842[0]!).singletonWord
            have hs : rawFrame00Block0841.size=256 := beq_iff_eq.mp rawFrame00Block0841_size_checked
            have hh := of_decide_eq_true rawFrame00Block0842_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0842[255]!).singletonWord<(rawFrame00Block0843[0]!).singletonWord
            have hs : rawFrame00Block0842.size=256 := beq_iff_eq.mp rawFrame00Block0842_size_checked
            have hh := of_decide_eq_true rawFrame00Block0843_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0843[255]!).singletonWord<(rawFrame00Block0844[0]!).singletonWord
            have hs : rawFrame00Block0843.size=256 := beq_iff_eq.mp rawFrame00Block0843_size_checked
            have hh := of_decide_eq_true rawFrame00Block0844_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0844[255]!).singletonWord<(rawFrame00Block0845[0]!).singletonWord
            have hs : rawFrame00Block0844.size=256 := beq_iff_eq.mp rawFrame00Block0844_size_checked
            have hh := of_decide_eq_true rawFrame00Block0845_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0845[255]!).singletonWord<(rawFrame00Block0846[0]!).singletonWord
            have hs : rawFrame00Block0845.size=256 := beq_iff_eq.mp rawFrame00Block0845_size_checked
            have hh := of_decide_eq_true rawFrame00Block0846_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0846[255]!).singletonWord<(rawFrame00Block0847[0]!).singletonWord
            have hs : rawFrame00Block0846.size=256 := beq_iff_eq.mp rawFrame00Block0846_size_checked
            have hh := of_decide_eq_true rawFrame00Block0847_boundary_checked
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
            change (rawFrame00Block0847[255]!).singletonWord<(rawFrame00Block0848[0]!).singletonWord
            have hs : rawFrame00Block0847.size=256 := beq_iff_eq.mp rawFrame00Block0847_size_checked
            have hh := of_decide_eq_true rawFrame00Block0848_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0848[255]!).singletonWord<(rawFrame00Block0849[0]!).singletonWord
            have hs : rawFrame00Block0848.size=256 := beq_iff_eq.mp rawFrame00Block0848_size_checked
            have hh := of_decide_eq_true rawFrame00Block0849_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0849[255]!).singletonWord<(rawFrame00Block0850[0]!).singletonWord
            have hs : rawFrame00Block0849.size=256 := beq_iff_eq.mp rawFrame00Block0849_size_checked
            have hh := of_decide_eq_true rawFrame00Block0850_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0850[255]!).singletonWord<(rawFrame00Block0851[0]!).singletonWord
            have hs : rawFrame00Block0850.size=256 := beq_iff_eq.mp rawFrame00Block0850_size_checked
            have hh := of_decide_eq_true rawFrame00Block0851_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0851[255]!).singletonWord<(rawFrame00Block0852[0]!).singletonWord
            have hs : rawFrame00Block0851.size=256 := beq_iff_eq.mp rawFrame00Block0851_size_checked
            have hh := of_decide_eq_true rawFrame00Block0852_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0852[255]!).singletonWord<(rawFrame00Block0853[0]!).singletonWord
            have hs : rawFrame00Block0852.size=256 := beq_iff_eq.mp rawFrame00Block0852_size_checked
            have hh := of_decide_eq_true rawFrame00Block0853_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0853[255]!).singletonWord<(rawFrame00Block0854[0]!).singletonWord
            have hs : rawFrame00Block0853.size=256 := beq_iff_eq.mp rawFrame00Block0853_size_checked
            have hh := of_decide_eq_true rawFrame00Block0854_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0854[255]!).singletonWord<(rawFrame00Block0855[0]!).singletonWord
            have hs : rawFrame00Block0854.size=256 := beq_iff_eq.mp rawFrame00Block0854_size_checked
            have hh := of_decide_eq_true rawFrame00Block0855_boundary_checked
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
            change (rawFrame00Block0855[255]!).singletonWord<(rawFrame00Block0856[0]!).singletonWord
            have hs : rawFrame00Block0855.size=256 := beq_iff_eq.mp rawFrame00Block0855_size_checked
            have hh := of_decide_eq_true rawFrame00Block0856_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0856[255]!).singletonWord<(rawFrame00Block0857[0]!).singletonWord
            have hs : rawFrame00Block0856.size=256 := beq_iff_eq.mp rawFrame00Block0856_size_checked
            have hh := of_decide_eq_true rawFrame00Block0857_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0857[255]!).singletonWord<(rawFrame00Block0858[0]!).singletonWord
            have hs : rawFrame00Block0857.size=256 := beq_iff_eq.mp rawFrame00Block0857_size_checked
            have hh := of_decide_eq_true rawFrame00Block0858_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0858[255]!).singletonWord<(rawFrame00Block0859[0]!).singletonWord
            have hs : rawFrame00Block0858.size=256 := beq_iff_eq.mp rawFrame00Block0858_size_checked
            have hh := of_decide_eq_true rawFrame00Block0859_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0859[255]!).singletonWord<(rawFrame00Block0860[0]!).singletonWord
            have hs : rawFrame00Block0859.size=256 := beq_iff_eq.mp rawFrame00Block0859_size_checked
            have hh := of_decide_eq_true rawFrame00Block0860_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0860[255]!).singletonWord<(rawFrame00Block0861[0]!).singletonWord
            have hs : rawFrame00Block0860.size=256 := beq_iff_eq.mp rawFrame00Block0860_size_checked
            have hh := of_decide_eq_true rawFrame00Block0861_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0861[255]!).singletonWord<(rawFrame00Block0862[0]!).singletonWord
            have hs : rawFrame00Block0861.size=256 := beq_iff_eq.mp rawFrame00Block0861_size_checked
            have hh := of_decide_eq_true rawFrame00Block0862_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0862[255]!).singletonWord<(rawFrame00Block0863[0]!).singletonWord
            have hs : rawFrame00Block0862.size=256 := beq_iff_eq.mp rawFrame00Block0862_size_checked
            have hh := of_decide_eq_true rawFrame00Block0863_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00026_checked
#print axioms RawPart00026_size
#print axioms RawPart00026_boundary

end TanukiP62.RawSyndromeCover.CertificateData
