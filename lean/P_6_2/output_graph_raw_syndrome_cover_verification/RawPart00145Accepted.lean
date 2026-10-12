import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00145Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part145Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part144Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00145_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00145Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4640=true
              exact rawFrame00Block4640_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4641=true
              exact rawFrame00Block4641_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4642=true
              exact rawFrame00Block4642_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4643=true
              exact rawFrame00Block4643_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4644=true
              exact rawFrame00Block4644_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4645=true
              exact rawFrame00Block4645_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4646=true
              exact rawFrame00Block4646_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4647=true
              exact rawFrame00Block4647_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4648=true
              exact rawFrame00Block4648_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4649=true
              exact rawFrame00Block4649_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4650=true
              exact rawFrame00Block4650_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4651=true
              exact rawFrame00Block4651_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4652=true
              exact rawFrame00Block4652_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4653=true
              exact rawFrame00Block4653_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4654=true
              exact rawFrame00Block4654_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4655=true
              exact rawFrame00Block4655_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4656=true
              exact rawFrame00Block4656_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4657=true
              exact rawFrame00Block4657_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4658=true
              exact rawFrame00Block4658_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4659=true
              exact rawFrame00Block4659_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4660=true
              exact rawFrame00Block4660_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4661=true
              exact rawFrame00Block4661_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4662=true
              exact rawFrame00Block4662_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4663=true
              exact rawFrame00Block4663_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4664=true
              exact rawFrame00Block4664_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4665=true
              exact rawFrame00Block4665_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4666=true
              exact rawFrame00Block4666_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4667=true
              exact rawFrame00Block4667_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4668=true
              exact rawFrame00Block4668_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4669=true
              exact rawFrame00Block4669_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4670=true
              exact rawFrame00Block4670_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4671=true
              exact rawFrame00Block4671_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00145Lookup b)=true
    rw [show rawPart00145Lookup b=#[] by simp only [rawPart00145Lookup,if_neg hc]]
    rfl

theorem RawPart00145_size (b : Nat) (hb : b<32) : (rawPart00145Lookup b).size=min 256 (1562275-256*(4640+b)) := by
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
              change rawFrame00Block4640.size=min 256 (1562275-256*(4640+0))
              have he : min 256 (1562275-256*(4640+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4640_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4641.size=min 256 (1562275-256*(4640+1))
              have he : min 256 (1562275-256*(4640+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4641_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4642.size=min 256 (1562275-256*(4640+2))
              have he : min 256 (1562275-256*(4640+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4642_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4643.size=min 256 (1562275-256*(4640+3))
              have he : min 256 (1562275-256*(4640+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4643_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4644.size=min 256 (1562275-256*(4640+4))
              have he : min 256 (1562275-256*(4640+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4644_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4645.size=min 256 (1562275-256*(4640+5))
              have he : min 256 (1562275-256*(4640+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4645_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4646.size=min 256 (1562275-256*(4640+6))
              have he : min 256 (1562275-256*(4640+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4646_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4647.size=min 256 (1562275-256*(4640+7))
              have he : min 256 (1562275-256*(4640+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4647_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4648.size=min 256 (1562275-256*(4640+8))
              have he : min 256 (1562275-256*(4640+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4648_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4649.size=min 256 (1562275-256*(4640+9))
              have he : min 256 (1562275-256*(4640+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4649_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4650.size=min 256 (1562275-256*(4640+10))
              have he : min 256 (1562275-256*(4640+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4650_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4651.size=min 256 (1562275-256*(4640+11))
              have he : min 256 (1562275-256*(4640+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4651_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4652.size=min 256 (1562275-256*(4640+12))
              have he : min 256 (1562275-256*(4640+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4652_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4653.size=min 256 (1562275-256*(4640+13))
              have he : min 256 (1562275-256*(4640+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4653_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4654.size=min 256 (1562275-256*(4640+14))
              have he : min 256 (1562275-256*(4640+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4654_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4655.size=min 256 (1562275-256*(4640+15))
              have he : min 256 (1562275-256*(4640+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4655_size_checked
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
              change rawFrame00Block4656.size=min 256 (1562275-256*(4640+16))
              have he : min 256 (1562275-256*(4640+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4656_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4657.size=min 256 (1562275-256*(4640+17))
              have he : min 256 (1562275-256*(4640+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4657_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4658.size=min 256 (1562275-256*(4640+18))
              have he : min 256 (1562275-256*(4640+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4658_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4659.size=min 256 (1562275-256*(4640+19))
              have he : min 256 (1562275-256*(4640+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4659_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4660.size=min 256 (1562275-256*(4640+20))
              have he : min 256 (1562275-256*(4640+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4660_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4661.size=min 256 (1562275-256*(4640+21))
              have he : min 256 (1562275-256*(4640+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4661_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4662.size=min 256 (1562275-256*(4640+22))
              have he : min 256 (1562275-256*(4640+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4662_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4663.size=min 256 (1562275-256*(4640+23))
              have he : min 256 (1562275-256*(4640+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4663_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4664.size=min 256 (1562275-256*(4640+24))
              have he : min 256 (1562275-256*(4640+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4664_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4665.size=min 256 (1562275-256*(4640+25))
              have he : min 256 (1562275-256*(4640+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4665_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4666.size=min 256 (1562275-256*(4640+26))
              have he : min 256 (1562275-256*(4640+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4666_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4667.size=min 256 (1562275-256*(4640+27))
              have he : min 256 (1562275-256*(4640+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4667_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4668.size=min 256 (1562275-256*(4640+28))
              have he : min 256 (1562275-256*(4640+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4668_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4669.size=min 256 (1562275-256*(4640+29))
              have he : min 256 (1562275-256*(4640+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4669_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4670.size=min 256 (1562275-256*(4640+30))
              have he : min 256 (1562275-256*(4640+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4670_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4671.size=min 256 (1562275-256*(4640+31))
              have he : min 256 (1562275-256*(4640+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4671_size_checked
  ·
    have he : 1562275≤256*(4640+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00145Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00145_boundary (b : Nat) (hb : b<32) (hpos : 0<4640+b) (hactive : 256*(4640+b)<1562275) :
    ((if b=0 then rawPart00145Previous else rawPart00145Lookup (b-1))[255]!).singletonWord <
      ((rawPart00145Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4639[255]!).singletonWord<(rawFrame00Block4640[0]!).singletonWord
            have hs : rawFrame00Block4639.size=256 := beq_iff_eq.mp rawFrame00Block4639_size_checked
            have hh := of_decide_eq_true rawFrame00Block4640_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4640[255]!).singletonWord<(rawFrame00Block4641[0]!).singletonWord
            have hs : rawFrame00Block4640.size=256 := beq_iff_eq.mp rawFrame00Block4640_size_checked
            have hh := of_decide_eq_true rawFrame00Block4641_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4641[255]!).singletonWord<(rawFrame00Block4642[0]!).singletonWord
            have hs : rawFrame00Block4641.size=256 := beq_iff_eq.mp rawFrame00Block4641_size_checked
            have hh := of_decide_eq_true rawFrame00Block4642_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4642[255]!).singletonWord<(rawFrame00Block4643[0]!).singletonWord
            have hs : rawFrame00Block4642.size=256 := beq_iff_eq.mp rawFrame00Block4642_size_checked
            have hh := of_decide_eq_true rawFrame00Block4643_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4643[255]!).singletonWord<(rawFrame00Block4644[0]!).singletonWord
            have hs : rawFrame00Block4643.size=256 := beq_iff_eq.mp rawFrame00Block4643_size_checked
            have hh := of_decide_eq_true rawFrame00Block4644_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4644[255]!).singletonWord<(rawFrame00Block4645[0]!).singletonWord
            have hs : rawFrame00Block4644.size=256 := beq_iff_eq.mp rawFrame00Block4644_size_checked
            have hh := of_decide_eq_true rawFrame00Block4645_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4645[255]!).singletonWord<(rawFrame00Block4646[0]!).singletonWord
            have hs : rawFrame00Block4645.size=256 := beq_iff_eq.mp rawFrame00Block4645_size_checked
            have hh := of_decide_eq_true rawFrame00Block4646_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4646[255]!).singletonWord<(rawFrame00Block4647[0]!).singletonWord
            have hs : rawFrame00Block4646.size=256 := beq_iff_eq.mp rawFrame00Block4646_size_checked
            have hh := of_decide_eq_true rawFrame00Block4647_boundary_checked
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
            change (rawFrame00Block4647[255]!).singletonWord<(rawFrame00Block4648[0]!).singletonWord
            have hs : rawFrame00Block4647.size=256 := beq_iff_eq.mp rawFrame00Block4647_size_checked
            have hh := of_decide_eq_true rawFrame00Block4648_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4648[255]!).singletonWord<(rawFrame00Block4649[0]!).singletonWord
            have hs : rawFrame00Block4648.size=256 := beq_iff_eq.mp rawFrame00Block4648_size_checked
            have hh := of_decide_eq_true rawFrame00Block4649_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4649[255]!).singletonWord<(rawFrame00Block4650[0]!).singletonWord
            have hs : rawFrame00Block4649.size=256 := beq_iff_eq.mp rawFrame00Block4649_size_checked
            have hh := of_decide_eq_true rawFrame00Block4650_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4650[255]!).singletonWord<(rawFrame00Block4651[0]!).singletonWord
            have hs : rawFrame00Block4650.size=256 := beq_iff_eq.mp rawFrame00Block4650_size_checked
            have hh := of_decide_eq_true rawFrame00Block4651_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4651[255]!).singletonWord<(rawFrame00Block4652[0]!).singletonWord
            have hs : rawFrame00Block4651.size=256 := beq_iff_eq.mp rawFrame00Block4651_size_checked
            have hh := of_decide_eq_true rawFrame00Block4652_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4652[255]!).singletonWord<(rawFrame00Block4653[0]!).singletonWord
            have hs : rawFrame00Block4652.size=256 := beq_iff_eq.mp rawFrame00Block4652_size_checked
            have hh := of_decide_eq_true rawFrame00Block4653_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4653[255]!).singletonWord<(rawFrame00Block4654[0]!).singletonWord
            have hs : rawFrame00Block4653.size=256 := beq_iff_eq.mp rawFrame00Block4653_size_checked
            have hh := of_decide_eq_true rawFrame00Block4654_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4654[255]!).singletonWord<(rawFrame00Block4655[0]!).singletonWord
            have hs : rawFrame00Block4654.size=256 := beq_iff_eq.mp rawFrame00Block4654_size_checked
            have hh := of_decide_eq_true rawFrame00Block4655_boundary_checked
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
            change (rawFrame00Block4655[255]!).singletonWord<(rawFrame00Block4656[0]!).singletonWord
            have hs : rawFrame00Block4655.size=256 := beq_iff_eq.mp rawFrame00Block4655_size_checked
            have hh := of_decide_eq_true rawFrame00Block4656_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4656[255]!).singletonWord<(rawFrame00Block4657[0]!).singletonWord
            have hs : rawFrame00Block4656.size=256 := beq_iff_eq.mp rawFrame00Block4656_size_checked
            have hh := of_decide_eq_true rawFrame00Block4657_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4657[255]!).singletonWord<(rawFrame00Block4658[0]!).singletonWord
            have hs : rawFrame00Block4657.size=256 := beq_iff_eq.mp rawFrame00Block4657_size_checked
            have hh := of_decide_eq_true rawFrame00Block4658_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4658[255]!).singletonWord<(rawFrame00Block4659[0]!).singletonWord
            have hs : rawFrame00Block4658.size=256 := beq_iff_eq.mp rawFrame00Block4658_size_checked
            have hh := of_decide_eq_true rawFrame00Block4659_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4659[255]!).singletonWord<(rawFrame00Block4660[0]!).singletonWord
            have hs : rawFrame00Block4659.size=256 := beq_iff_eq.mp rawFrame00Block4659_size_checked
            have hh := of_decide_eq_true rawFrame00Block4660_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4660[255]!).singletonWord<(rawFrame00Block4661[0]!).singletonWord
            have hs : rawFrame00Block4660.size=256 := beq_iff_eq.mp rawFrame00Block4660_size_checked
            have hh := of_decide_eq_true rawFrame00Block4661_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4661[255]!).singletonWord<(rawFrame00Block4662[0]!).singletonWord
            have hs : rawFrame00Block4661.size=256 := beq_iff_eq.mp rawFrame00Block4661_size_checked
            have hh := of_decide_eq_true rawFrame00Block4662_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4662[255]!).singletonWord<(rawFrame00Block4663[0]!).singletonWord
            have hs : rawFrame00Block4662.size=256 := beq_iff_eq.mp rawFrame00Block4662_size_checked
            have hh := of_decide_eq_true rawFrame00Block4663_boundary_checked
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
            change (rawFrame00Block4663[255]!).singletonWord<(rawFrame00Block4664[0]!).singletonWord
            have hs : rawFrame00Block4663.size=256 := beq_iff_eq.mp rawFrame00Block4663_size_checked
            have hh := of_decide_eq_true rawFrame00Block4664_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4664[255]!).singletonWord<(rawFrame00Block4665[0]!).singletonWord
            have hs : rawFrame00Block4664.size=256 := beq_iff_eq.mp rawFrame00Block4664_size_checked
            have hh := of_decide_eq_true rawFrame00Block4665_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4665[255]!).singletonWord<(rawFrame00Block4666[0]!).singletonWord
            have hs : rawFrame00Block4665.size=256 := beq_iff_eq.mp rawFrame00Block4665_size_checked
            have hh := of_decide_eq_true rawFrame00Block4666_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4666[255]!).singletonWord<(rawFrame00Block4667[0]!).singletonWord
            have hs : rawFrame00Block4666.size=256 := beq_iff_eq.mp rawFrame00Block4666_size_checked
            have hh := of_decide_eq_true rawFrame00Block4667_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4667[255]!).singletonWord<(rawFrame00Block4668[0]!).singletonWord
            have hs : rawFrame00Block4667.size=256 := beq_iff_eq.mp rawFrame00Block4667_size_checked
            have hh := of_decide_eq_true rawFrame00Block4668_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4668[255]!).singletonWord<(rawFrame00Block4669[0]!).singletonWord
            have hs : rawFrame00Block4668.size=256 := beq_iff_eq.mp rawFrame00Block4668_size_checked
            have hh := of_decide_eq_true rawFrame00Block4669_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4669[255]!).singletonWord<(rawFrame00Block4670[0]!).singletonWord
            have hs : rawFrame00Block4669.size=256 := beq_iff_eq.mp rawFrame00Block4669_size_checked
            have hh := of_decide_eq_true rawFrame00Block4670_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4670[255]!).singletonWord<(rawFrame00Block4671[0]!).singletonWord
            have hs : rawFrame00Block4670.size=256 := beq_iff_eq.mp rawFrame00Block4670_size_checked
            have hh := of_decide_eq_true rawFrame00Block4671_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00145_checked
#print axioms RawPart00145_size
#print axioms RawPart00145_boundary

end TanukiP62.RawSyndromeCover.CertificateData
