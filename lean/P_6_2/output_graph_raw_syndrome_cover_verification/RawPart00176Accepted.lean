import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00176Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part176Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part175Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00176_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00176Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5632=true
              exact rawFrame00Block5632_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5633=true
              exact rawFrame00Block5633_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5634=true
              exact rawFrame00Block5634_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5635=true
              exact rawFrame00Block5635_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5636=true
              exact rawFrame00Block5636_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5637=true
              exact rawFrame00Block5637_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5638=true
              exact rawFrame00Block5638_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5639=true
              exact rawFrame00Block5639_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5640=true
              exact rawFrame00Block5640_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5641=true
              exact rawFrame00Block5641_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5642=true
              exact rawFrame00Block5642_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5643=true
              exact rawFrame00Block5643_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5644=true
              exact rawFrame00Block5644_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5645=true
              exact rawFrame00Block5645_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5646=true
              exact rawFrame00Block5646_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5647=true
              exact rawFrame00Block5647_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5648=true
              exact rawFrame00Block5648_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5649=true
              exact rawFrame00Block5649_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5650=true
              exact rawFrame00Block5650_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5651=true
              exact rawFrame00Block5651_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5652=true
              exact rawFrame00Block5652_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5653=true
              exact rawFrame00Block5653_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5654=true
              exact rawFrame00Block5654_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5655=true
              exact rawFrame00Block5655_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5656=true
              exact rawFrame00Block5656_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5657=true
              exact rawFrame00Block5657_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5658=true
              exact rawFrame00Block5658_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5659=true
              exact rawFrame00Block5659_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5660=true
              exact rawFrame00Block5660_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5661=true
              exact rawFrame00Block5661_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5662=true
              exact rawFrame00Block5662_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5663=true
              exact rawFrame00Block5663_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00176Lookup b)=true
    rw [show rawPart00176Lookup b=#[] by simp only [rawPart00176Lookup,if_neg hc]]
    rfl

theorem RawPart00176_size (b : Nat) (hb : b<32) : (rawPart00176Lookup b).size=min 256 (1562275-256*(5632+b)) := by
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
              change rawFrame00Block5632.size=min 256 (1562275-256*(5632+0))
              have he : min 256 (1562275-256*(5632+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5632_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5633.size=min 256 (1562275-256*(5632+1))
              have he : min 256 (1562275-256*(5632+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5633_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5634.size=min 256 (1562275-256*(5632+2))
              have he : min 256 (1562275-256*(5632+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5634_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5635.size=min 256 (1562275-256*(5632+3))
              have he : min 256 (1562275-256*(5632+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5635_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5636.size=min 256 (1562275-256*(5632+4))
              have he : min 256 (1562275-256*(5632+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5636_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5637.size=min 256 (1562275-256*(5632+5))
              have he : min 256 (1562275-256*(5632+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5637_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5638.size=min 256 (1562275-256*(5632+6))
              have he : min 256 (1562275-256*(5632+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5638_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5639.size=min 256 (1562275-256*(5632+7))
              have he : min 256 (1562275-256*(5632+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5639_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5640.size=min 256 (1562275-256*(5632+8))
              have he : min 256 (1562275-256*(5632+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5640_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5641.size=min 256 (1562275-256*(5632+9))
              have he : min 256 (1562275-256*(5632+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5641_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5642.size=min 256 (1562275-256*(5632+10))
              have he : min 256 (1562275-256*(5632+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5642_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5643.size=min 256 (1562275-256*(5632+11))
              have he : min 256 (1562275-256*(5632+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5643_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5644.size=min 256 (1562275-256*(5632+12))
              have he : min 256 (1562275-256*(5632+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5644_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5645.size=min 256 (1562275-256*(5632+13))
              have he : min 256 (1562275-256*(5632+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5645_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5646.size=min 256 (1562275-256*(5632+14))
              have he : min 256 (1562275-256*(5632+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5646_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5647.size=min 256 (1562275-256*(5632+15))
              have he : min 256 (1562275-256*(5632+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5647_size_checked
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
              change rawFrame00Block5648.size=min 256 (1562275-256*(5632+16))
              have he : min 256 (1562275-256*(5632+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5648_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5649.size=min 256 (1562275-256*(5632+17))
              have he : min 256 (1562275-256*(5632+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5649_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5650.size=min 256 (1562275-256*(5632+18))
              have he : min 256 (1562275-256*(5632+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5650_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5651.size=min 256 (1562275-256*(5632+19))
              have he : min 256 (1562275-256*(5632+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5651_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5652.size=min 256 (1562275-256*(5632+20))
              have he : min 256 (1562275-256*(5632+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5652_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5653.size=min 256 (1562275-256*(5632+21))
              have he : min 256 (1562275-256*(5632+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5653_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5654.size=min 256 (1562275-256*(5632+22))
              have he : min 256 (1562275-256*(5632+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5654_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5655.size=min 256 (1562275-256*(5632+23))
              have he : min 256 (1562275-256*(5632+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5655_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5656.size=min 256 (1562275-256*(5632+24))
              have he : min 256 (1562275-256*(5632+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5656_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5657.size=min 256 (1562275-256*(5632+25))
              have he : min 256 (1562275-256*(5632+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5657_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5658.size=min 256 (1562275-256*(5632+26))
              have he : min 256 (1562275-256*(5632+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5658_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5659.size=min 256 (1562275-256*(5632+27))
              have he : min 256 (1562275-256*(5632+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5659_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5660.size=min 256 (1562275-256*(5632+28))
              have he : min 256 (1562275-256*(5632+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5660_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5661.size=min 256 (1562275-256*(5632+29))
              have he : min 256 (1562275-256*(5632+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5661_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5662.size=min 256 (1562275-256*(5632+30))
              have he : min 256 (1562275-256*(5632+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5662_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5663.size=min 256 (1562275-256*(5632+31))
              have he : min 256 (1562275-256*(5632+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5663_size_checked
  ·
    have he : 1562275≤256*(5632+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00176Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00176_boundary (b : Nat) (hb : b<32) (hpos : 0<5632+b) (hactive : 256*(5632+b)<1562275) :
    ((if b=0 then rawPart00176Previous else rawPart00176Lookup (b-1))[255]!).singletonWord <
      ((rawPart00176Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5631[255]!).singletonWord<(rawFrame00Block5632[0]!).singletonWord
            have hs : rawFrame00Block5631.size=256 := beq_iff_eq.mp rawFrame00Block5631_size_checked
            have hh := of_decide_eq_true rawFrame00Block5632_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5632[255]!).singletonWord<(rawFrame00Block5633[0]!).singletonWord
            have hs : rawFrame00Block5632.size=256 := beq_iff_eq.mp rawFrame00Block5632_size_checked
            have hh := of_decide_eq_true rawFrame00Block5633_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5633[255]!).singletonWord<(rawFrame00Block5634[0]!).singletonWord
            have hs : rawFrame00Block5633.size=256 := beq_iff_eq.mp rawFrame00Block5633_size_checked
            have hh := of_decide_eq_true rawFrame00Block5634_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5634[255]!).singletonWord<(rawFrame00Block5635[0]!).singletonWord
            have hs : rawFrame00Block5634.size=256 := beq_iff_eq.mp rawFrame00Block5634_size_checked
            have hh := of_decide_eq_true rawFrame00Block5635_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5635[255]!).singletonWord<(rawFrame00Block5636[0]!).singletonWord
            have hs : rawFrame00Block5635.size=256 := beq_iff_eq.mp rawFrame00Block5635_size_checked
            have hh := of_decide_eq_true rawFrame00Block5636_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5636[255]!).singletonWord<(rawFrame00Block5637[0]!).singletonWord
            have hs : rawFrame00Block5636.size=256 := beq_iff_eq.mp rawFrame00Block5636_size_checked
            have hh := of_decide_eq_true rawFrame00Block5637_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5637[255]!).singletonWord<(rawFrame00Block5638[0]!).singletonWord
            have hs : rawFrame00Block5637.size=256 := beq_iff_eq.mp rawFrame00Block5637_size_checked
            have hh := of_decide_eq_true rawFrame00Block5638_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5638[255]!).singletonWord<(rawFrame00Block5639[0]!).singletonWord
            have hs : rawFrame00Block5638.size=256 := beq_iff_eq.mp rawFrame00Block5638_size_checked
            have hh := of_decide_eq_true rawFrame00Block5639_boundary_checked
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
            change (rawFrame00Block5639[255]!).singletonWord<(rawFrame00Block5640[0]!).singletonWord
            have hs : rawFrame00Block5639.size=256 := beq_iff_eq.mp rawFrame00Block5639_size_checked
            have hh := of_decide_eq_true rawFrame00Block5640_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5640[255]!).singletonWord<(rawFrame00Block5641[0]!).singletonWord
            have hs : rawFrame00Block5640.size=256 := beq_iff_eq.mp rawFrame00Block5640_size_checked
            have hh := of_decide_eq_true rawFrame00Block5641_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5641[255]!).singletonWord<(rawFrame00Block5642[0]!).singletonWord
            have hs : rawFrame00Block5641.size=256 := beq_iff_eq.mp rawFrame00Block5641_size_checked
            have hh := of_decide_eq_true rawFrame00Block5642_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5642[255]!).singletonWord<(rawFrame00Block5643[0]!).singletonWord
            have hs : rawFrame00Block5642.size=256 := beq_iff_eq.mp rawFrame00Block5642_size_checked
            have hh := of_decide_eq_true rawFrame00Block5643_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5643[255]!).singletonWord<(rawFrame00Block5644[0]!).singletonWord
            have hs : rawFrame00Block5643.size=256 := beq_iff_eq.mp rawFrame00Block5643_size_checked
            have hh := of_decide_eq_true rawFrame00Block5644_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5644[255]!).singletonWord<(rawFrame00Block5645[0]!).singletonWord
            have hs : rawFrame00Block5644.size=256 := beq_iff_eq.mp rawFrame00Block5644_size_checked
            have hh := of_decide_eq_true rawFrame00Block5645_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5645[255]!).singletonWord<(rawFrame00Block5646[0]!).singletonWord
            have hs : rawFrame00Block5645.size=256 := beq_iff_eq.mp rawFrame00Block5645_size_checked
            have hh := of_decide_eq_true rawFrame00Block5646_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5646[255]!).singletonWord<(rawFrame00Block5647[0]!).singletonWord
            have hs : rawFrame00Block5646.size=256 := beq_iff_eq.mp rawFrame00Block5646_size_checked
            have hh := of_decide_eq_true rawFrame00Block5647_boundary_checked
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
            change (rawFrame00Block5647[255]!).singletonWord<(rawFrame00Block5648[0]!).singletonWord
            have hs : rawFrame00Block5647.size=256 := beq_iff_eq.mp rawFrame00Block5647_size_checked
            have hh := of_decide_eq_true rawFrame00Block5648_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5648[255]!).singletonWord<(rawFrame00Block5649[0]!).singletonWord
            have hs : rawFrame00Block5648.size=256 := beq_iff_eq.mp rawFrame00Block5648_size_checked
            have hh := of_decide_eq_true rawFrame00Block5649_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5649[255]!).singletonWord<(rawFrame00Block5650[0]!).singletonWord
            have hs : rawFrame00Block5649.size=256 := beq_iff_eq.mp rawFrame00Block5649_size_checked
            have hh := of_decide_eq_true rawFrame00Block5650_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5650[255]!).singletonWord<(rawFrame00Block5651[0]!).singletonWord
            have hs : rawFrame00Block5650.size=256 := beq_iff_eq.mp rawFrame00Block5650_size_checked
            have hh := of_decide_eq_true rawFrame00Block5651_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5651[255]!).singletonWord<(rawFrame00Block5652[0]!).singletonWord
            have hs : rawFrame00Block5651.size=256 := beq_iff_eq.mp rawFrame00Block5651_size_checked
            have hh := of_decide_eq_true rawFrame00Block5652_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5652[255]!).singletonWord<(rawFrame00Block5653[0]!).singletonWord
            have hs : rawFrame00Block5652.size=256 := beq_iff_eq.mp rawFrame00Block5652_size_checked
            have hh := of_decide_eq_true rawFrame00Block5653_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5653[255]!).singletonWord<(rawFrame00Block5654[0]!).singletonWord
            have hs : rawFrame00Block5653.size=256 := beq_iff_eq.mp rawFrame00Block5653_size_checked
            have hh := of_decide_eq_true rawFrame00Block5654_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5654[255]!).singletonWord<(rawFrame00Block5655[0]!).singletonWord
            have hs : rawFrame00Block5654.size=256 := beq_iff_eq.mp rawFrame00Block5654_size_checked
            have hh := of_decide_eq_true rawFrame00Block5655_boundary_checked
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
            change (rawFrame00Block5655[255]!).singletonWord<(rawFrame00Block5656[0]!).singletonWord
            have hs : rawFrame00Block5655.size=256 := beq_iff_eq.mp rawFrame00Block5655_size_checked
            have hh := of_decide_eq_true rawFrame00Block5656_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5656[255]!).singletonWord<(rawFrame00Block5657[0]!).singletonWord
            have hs : rawFrame00Block5656.size=256 := beq_iff_eq.mp rawFrame00Block5656_size_checked
            have hh := of_decide_eq_true rawFrame00Block5657_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5657[255]!).singletonWord<(rawFrame00Block5658[0]!).singletonWord
            have hs : rawFrame00Block5657.size=256 := beq_iff_eq.mp rawFrame00Block5657_size_checked
            have hh := of_decide_eq_true rawFrame00Block5658_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5658[255]!).singletonWord<(rawFrame00Block5659[0]!).singletonWord
            have hs : rawFrame00Block5658.size=256 := beq_iff_eq.mp rawFrame00Block5658_size_checked
            have hh := of_decide_eq_true rawFrame00Block5659_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5659[255]!).singletonWord<(rawFrame00Block5660[0]!).singletonWord
            have hs : rawFrame00Block5659.size=256 := beq_iff_eq.mp rawFrame00Block5659_size_checked
            have hh := of_decide_eq_true rawFrame00Block5660_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5660[255]!).singletonWord<(rawFrame00Block5661[0]!).singletonWord
            have hs : rawFrame00Block5660.size=256 := beq_iff_eq.mp rawFrame00Block5660_size_checked
            have hh := of_decide_eq_true rawFrame00Block5661_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5661[255]!).singletonWord<(rawFrame00Block5662[0]!).singletonWord
            have hs : rawFrame00Block5661.size=256 := beq_iff_eq.mp rawFrame00Block5661_size_checked
            have hh := of_decide_eq_true rawFrame00Block5662_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5662[255]!).singletonWord<(rawFrame00Block5663[0]!).singletonWord
            have hs : rawFrame00Block5662.size=256 := beq_iff_eq.mp rawFrame00Block5662_size_checked
            have hh := of_decide_eq_true rawFrame00Block5663_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00176_checked
#print axioms RawPart00176_size
#print axioms RawPart00176_boundary

end TanukiP62.RawSyndromeCover.CertificateData
