import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00146Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part146Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part145Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00146_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00146Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4672=true
              exact rawFrame00Block4672_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4673=true
              exact rawFrame00Block4673_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4674=true
              exact rawFrame00Block4674_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4675=true
              exact rawFrame00Block4675_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4676=true
              exact rawFrame00Block4676_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4677=true
              exact rawFrame00Block4677_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4678=true
              exact rawFrame00Block4678_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4679=true
              exact rawFrame00Block4679_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4680=true
              exact rawFrame00Block4680_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4681=true
              exact rawFrame00Block4681_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4682=true
              exact rawFrame00Block4682_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4683=true
              exact rawFrame00Block4683_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4684=true
              exact rawFrame00Block4684_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4685=true
              exact rawFrame00Block4685_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4686=true
              exact rawFrame00Block4686_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4687=true
              exact rawFrame00Block4687_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4688=true
              exact rawFrame00Block4688_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4689=true
              exact rawFrame00Block4689_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4690=true
              exact rawFrame00Block4690_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4691=true
              exact rawFrame00Block4691_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4692=true
              exact rawFrame00Block4692_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4693=true
              exact rawFrame00Block4693_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4694=true
              exact rawFrame00Block4694_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4695=true
              exact rawFrame00Block4695_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4696=true
              exact rawFrame00Block4696_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4697=true
              exact rawFrame00Block4697_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4698=true
              exact rawFrame00Block4698_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4699=true
              exact rawFrame00Block4699_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4700=true
              exact rawFrame00Block4700_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4701=true
              exact rawFrame00Block4701_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4702=true
              exact rawFrame00Block4702_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4703=true
              exact rawFrame00Block4703_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00146Lookup b)=true
    rw [show rawPart00146Lookup b=#[] by simp only [rawPart00146Lookup,if_neg hc]]
    rfl

theorem RawPart00146_size (b : Nat) (hb : b<32) : (rawPart00146Lookup b).size=min 256 (1562275-256*(4672+b)) := by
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
              change rawFrame00Block4672.size=min 256 (1562275-256*(4672+0))
              have he : min 256 (1562275-256*(4672+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4672_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4673.size=min 256 (1562275-256*(4672+1))
              have he : min 256 (1562275-256*(4672+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4673_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4674.size=min 256 (1562275-256*(4672+2))
              have he : min 256 (1562275-256*(4672+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4674_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4675.size=min 256 (1562275-256*(4672+3))
              have he : min 256 (1562275-256*(4672+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4675_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4676.size=min 256 (1562275-256*(4672+4))
              have he : min 256 (1562275-256*(4672+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4676_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4677.size=min 256 (1562275-256*(4672+5))
              have he : min 256 (1562275-256*(4672+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4677_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4678.size=min 256 (1562275-256*(4672+6))
              have he : min 256 (1562275-256*(4672+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4678_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4679.size=min 256 (1562275-256*(4672+7))
              have he : min 256 (1562275-256*(4672+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4679_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4680.size=min 256 (1562275-256*(4672+8))
              have he : min 256 (1562275-256*(4672+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4680_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4681.size=min 256 (1562275-256*(4672+9))
              have he : min 256 (1562275-256*(4672+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4681_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4682.size=min 256 (1562275-256*(4672+10))
              have he : min 256 (1562275-256*(4672+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4682_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4683.size=min 256 (1562275-256*(4672+11))
              have he : min 256 (1562275-256*(4672+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4683_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4684.size=min 256 (1562275-256*(4672+12))
              have he : min 256 (1562275-256*(4672+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4684_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4685.size=min 256 (1562275-256*(4672+13))
              have he : min 256 (1562275-256*(4672+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4685_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4686.size=min 256 (1562275-256*(4672+14))
              have he : min 256 (1562275-256*(4672+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4686_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4687.size=min 256 (1562275-256*(4672+15))
              have he : min 256 (1562275-256*(4672+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4687_size_checked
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
              change rawFrame00Block4688.size=min 256 (1562275-256*(4672+16))
              have he : min 256 (1562275-256*(4672+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4688_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4689.size=min 256 (1562275-256*(4672+17))
              have he : min 256 (1562275-256*(4672+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4689_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4690.size=min 256 (1562275-256*(4672+18))
              have he : min 256 (1562275-256*(4672+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4690_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4691.size=min 256 (1562275-256*(4672+19))
              have he : min 256 (1562275-256*(4672+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4691_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4692.size=min 256 (1562275-256*(4672+20))
              have he : min 256 (1562275-256*(4672+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4692_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4693.size=min 256 (1562275-256*(4672+21))
              have he : min 256 (1562275-256*(4672+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4693_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4694.size=min 256 (1562275-256*(4672+22))
              have he : min 256 (1562275-256*(4672+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4694_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4695.size=min 256 (1562275-256*(4672+23))
              have he : min 256 (1562275-256*(4672+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4695_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4696.size=min 256 (1562275-256*(4672+24))
              have he : min 256 (1562275-256*(4672+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4696_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4697.size=min 256 (1562275-256*(4672+25))
              have he : min 256 (1562275-256*(4672+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4697_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4698.size=min 256 (1562275-256*(4672+26))
              have he : min 256 (1562275-256*(4672+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4698_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4699.size=min 256 (1562275-256*(4672+27))
              have he : min 256 (1562275-256*(4672+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4699_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4700.size=min 256 (1562275-256*(4672+28))
              have he : min 256 (1562275-256*(4672+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4700_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4701.size=min 256 (1562275-256*(4672+29))
              have he : min 256 (1562275-256*(4672+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4701_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4702.size=min 256 (1562275-256*(4672+30))
              have he : min 256 (1562275-256*(4672+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4702_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4703.size=min 256 (1562275-256*(4672+31))
              have he : min 256 (1562275-256*(4672+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4703_size_checked
  ·
    have he : 1562275≤256*(4672+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00146Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00146_boundary (b : Nat) (hb : b<32) (hpos : 0<4672+b) (hactive : 256*(4672+b)<1562275) :
    ((if b=0 then rawPart00146Previous else rawPart00146Lookup (b-1))[255]!).singletonWord <
      ((rawPart00146Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4671[255]!).singletonWord<(rawFrame00Block4672[0]!).singletonWord
            have hs : rawFrame00Block4671.size=256 := beq_iff_eq.mp rawFrame00Block4671_size_checked
            have hh := of_decide_eq_true rawFrame00Block4672_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4672[255]!).singletonWord<(rawFrame00Block4673[0]!).singletonWord
            have hs : rawFrame00Block4672.size=256 := beq_iff_eq.mp rawFrame00Block4672_size_checked
            have hh := of_decide_eq_true rawFrame00Block4673_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4673[255]!).singletonWord<(rawFrame00Block4674[0]!).singletonWord
            have hs : rawFrame00Block4673.size=256 := beq_iff_eq.mp rawFrame00Block4673_size_checked
            have hh := of_decide_eq_true rawFrame00Block4674_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4674[255]!).singletonWord<(rawFrame00Block4675[0]!).singletonWord
            have hs : rawFrame00Block4674.size=256 := beq_iff_eq.mp rawFrame00Block4674_size_checked
            have hh := of_decide_eq_true rawFrame00Block4675_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4675[255]!).singletonWord<(rawFrame00Block4676[0]!).singletonWord
            have hs : rawFrame00Block4675.size=256 := beq_iff_eq.mp rawFrame00Block4675_size_checked
            have hh := of_decide_eq_true rawFrame00Block4676_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4676[255]!).singletonWord<(rawFrame00Block4677[0]!).singletonWord
            have hs : rawFrame00Block4676.size=256 := beq_iff_eq.mp rawFrame00Block4676_size_checked
            have hh := of_decide_eq_true rawFrame00Block4677_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4677[255]!).singletonWord<(rawFrame00Block4678[0]!).singletonWord
            have hs : rawFrame00Block4677.size=256 := beq_iff_eq.mp rawFrame00Block4677_size_checked
            have hh := of_decide_eq_true rawFrame00Block4678_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4678[255]!).singletonWord<(rawFrame00Block4679[0]!).singletonWord
            have hs : rawFrame00Block4678.size=256 := beq_iff_eq.mp rawFrame00Block4678_size_checked
            have hh := of_decide_eq_true rawFrame00Block4679_boundary_checked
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
            change (rawFrame00Block4679[255]!).singletonWord<(rawFrame00Block4680[0]!).singletonWord
            have hs : rawFrame00Block4679.size=256 := beq_iff_eq.mp rawFrame00Block4679_size_checked
            have hh := of_decide_eq_true rawFrame00Block4680_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4680[255]!).singletonWord<(rawFrame00Block4681[0]!).singletonWord
            have hs : rawFrame00Block4680.size=256 := beq_iff_eq.mp rawFrame00Block4680_size_checked
            have hh := of_decide_eq_true rawFrame00Block4681_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4681[255]!).singletonWord<(rawFrame00Block4682[0]!).singletonWord
            have hs : rawFrame00Block4681.size=256 := beq_iff_eq.mp rawFrame00Block4681_size_checked
            have hh := of_decide_eq_true rawFrame00Block4682_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4682[255]!).singletonWord<(rawFrame00Block4683[0]!).singletonWord
            have hs : rawFrame00Block4682.size=256 := beq_iff_eq.mp rawFrame00Block4682_size_checked
            have hh := of_decide_eq_true rawFrame00Block4683_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4683[255]!).singletonWord<(rawFrame00Block4684[0]!).singletonWord
            have hs : rawFrame00Block4683.size=256 := beq_iff_eq.mp rawFrame00Block4683_size_checked
            have hh := of_decide_eq_true rawFrame00Block4684_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4684[255]!).singletonWord<(rawFrame00Block4685[0]!).singletonWord
            have hs : rawFrame00Block4684.size=256 := beq_iff_eq.mp rawFrame00Block4684_size_checked
            have hh := of_decide_eq_true rawFrame00Block4685_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4685[255]!).singletonWord<(rawFrame00Block4686[0]!).singletonWord
            have hs : rawFrame00Block4685.size=256 := beq_iff_eq.mp rawFrame00Block4685_size_checked
            have hh := of_decide_eq_true rawFrame00Block4686_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4686[255]!).singletonWord<(rawFrame00Block4687[0]!).singletonWord
            have hs : rawFrame00Block4686.size=256 := beq_iff_eq.mp rawFrame00Block4686_size_checked
            have hh := of_decide_eq_true rawFrame00Block4687_boundary_checked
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
            change (rawFrame00Block4687[255]!).singletonWord<(rawFrame00Block4688[0]!).singletonWord
            have hs : rawFrame00Block4687.size=256 := beq_iff_eq.mp rawFrame00Block4687_size_checked
            have hh := of_decide_eq_true rawFrame00Block4688_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4688[255]!).singletonWord<(rawFrame00Block4689[0]!).singletonWord
            have hs : rawFrame00Block4688.size=256 := beq_iff_eq.mp rawFrame00Block4688_size_checked
            have hh := of_decide_eq_true rawFrame00Block4689_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4689[255]!).singletonWord<(rawFrame00Block4690[0]!).singletonWord
            have hs : rawFrame00Block4689.size=256 := beq_iff_eq.mp rawFrame00Block4689_size_checked
            have hh := of_decide_eq_true rawFrame00Block4690_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4690[255]!).singletonWord<(rawFrame00Block4691[0]!).singletonWord
            have hs : rawFrame00Block4690.size=256 := beq_iff_eq.mp rawFrame00Block4690_size_checked
            have hh := of_decide_eq_true rawFrame00Block4691_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4691[255]!).singletonWord<(rawFrame00Block4692[0]!).singletonWord
            have hs : rawFrame00Block4691.size=256 := beq_iff_eq.mp rawFrame00Block4691_size_checked
            have hh := of_decide_eq_true rawFrame00Block4692_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4692[255]!).singletonWord<(rawFrame00Block4693[0]!).singletonWord
            have hs : rawFrame00Block4692.size=256 := beq_iff_eq.mp rawFrame00Block4692_size_checked
            have hh := of_decide_eq_true rawFrame00Block4693_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4693[255]!).singletonWord<(rawFrame00Block4694[0]!).singletonWord
            have hs : rawFrame00Block4693.size=256 := beq_iff_eq.mp rawFrame00Block4693_size_checked
            have hh := of_decide_eq_true rawFrame00Block4694_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4694[255]!).singletonWord<(rawFrame00Block4695[0]!).singletonWord
            have hs : rawFrame00Block4694.size=256 := beq_iff_eq.mp rawFrame00Block4694_size_checked
            have hh := of_decide_eq_true rawFrame00Block4695_boundary_checked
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
            change (rawFrame00Block4695[255]!).singletonWord<(rawFrame00Block4696[0]!).singletonWord
            have hs : rawFrame00Block4695.size=256 := beq_iff_eq.mp rawFrame00Block4695_size_checked
            have hh := of_decide_eq_true rawFrame00Block4696_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4696[255]!).singletonWord<(rawFrame00Block4697[0]!).singletonWord
            have hs : rawFrame00Block4696.size=256 := beq_iff_eq.mp rawFrame00Block4696_size_checked
            have hh := of_decide_eq_true rawFrame00Block4697_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4697[255]!).singletonWord<(rawFrame00Block4698[0]!).singletonWord
            have hs : rawFrame00Block4697.size=256 := beq_iff_eq.mp rawFrame00Block4697_size_checked
            have hh := of_decide_eq_true rawFrame00Block4698_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4698[255]!).singletonWord<(rawFrame00Block4699[0]!).singletonWord
            have hs : rawFrame00Block4698.size=256 := beq_iff_eq.mp rawFrame00Block4698_size_checked
            have hh := of_decide_eq_true rawFrame00Block4699_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4699[255]!).singletonWord<(rawFrame00Block4700[0]!).singletonWord
            have hs : rawFrame00Block4699.size=256 := beq_iff_eq.mp rawFrame00Block4699_size_checked
            have hh := of_decide_eq_true rawFrame00Block4700_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4700[255]!).singletonWord<(rawFrame00Block4701[0]!).singletonWord
            have hs : rawFrame00Block4700.size=256 := beq_iff_eq.mp rawFrame00Block4700_size_checked
            have hh := of_decide_eq_true rawFrame00Block4701_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4701[255]!).singletonWord<(rawFrame00Block4702[0]!).singletonWord
            have hs : rawFrame00Block4701.size=256 := beq_iff_eq.mp rawFrame00Block4701_size_checked
            have hh := of_decide_eq_true rawFrame00Block4702_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4702[255]!).singletonWord<(rawFrame00Block4703[0]!).singletonWord
            have hs : rawFrame00Block4702.size=256 := beq_iff_eq.mp rawFrame00Block4702_size_checked
            have hh := of_decide_eq_true rawFrame00Block4703_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00146_checked
#print axioms RawPart00146_size
#print axioms RawPart00146_boundary

end TanukiP62.RawSyndromeCover.CertificateData
