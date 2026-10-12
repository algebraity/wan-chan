import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00190Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part190Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part189Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00190_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00190Lookup b)=true := by
  by_cases hc : b<23
  ·
    by_cases h11 : b<11
    ·
      by_cases h5 : b<5
      ·
        by_cases h2 : b<2
        ·
          by_cases h1 : b<1
          ·
            have he : b=0 := by omega
            subst b
            change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6080=true
            exact rawFrame00Block6080_checked
          ·
            have he : b=1 := by omega
            subst b
            change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6081=true
            exact rawFrame00Block6081_checked
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6082=true
            exact rawFrame00Block6082_checked
          ·
            by_cases h4 : b<4
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6083=true
              exact rawFrame00Block6083_checked
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6084=true
              exact rawFrame00Block6084_checked
      ·
        by_cases h8 : b<8
        ·
          by_cases h6 : b<6
          ·
            have he : b=5 := by omega
            subst b
            change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6085=true
            exact rawFrame00Block6085_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6086=true
              exact rawFrame00Block6086_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6087=true
              exact rawFrame00Block6087_checked
        ·
          by_cases h9 : b<9
          ·
            have he : b=8 := by omega
            subst b
            change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6088=true
            exact rawFrame00Block6088_checked
          ·
            by_cases h10 : b<10
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6089=true
              exact rawFrame00Block6089_checked
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6090=true
              exact rawFrame00Block6090_checked
    ·
      by_cases h17 : b<17
      ·
        by_cases h14 : b<14
        ·
          by_cases h12 : b<12
          ·
            have he : b=11 := by omega
            subst b
            change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6091=true
            exact rawFrame00Block6091_checked
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6092=true
              exact rawFrame00Block6092_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6093=true
              exact rawFrame00Block6093_checked
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6094=true
            exact rawFrame00Block6094_checked
          ·
            by_cases h16 : b<16
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6095=true
              exact rawFrame00Block6095_checked
            ·
              have he : b=16 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6096=true
              exact rawFrame00Block6096_checked
      ·
        by_cases h20 : b<20
        ·
          by_cases h18 : b<18
          ·
            have he : b=17 := by omega
            subst b
            change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6097=true
            exact rawFrame00Block6097_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6098=true
              exact rawFrame00Block6098_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6099=true
              exact rawFrame00Block6099_checked
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6100=true
            exact rawFrame00Block6100_checked
          ·
            by_cases h22 : b<22
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6101=true
              exact rawFrame00Block6101_checked
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6102=true
              exact rawFrame00Block6102_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00190Lookup b)=true
    rw [show rawPart00190Lookup b=#[] by simp only [rawPart00190Lookup,if_neg hc]]
    rfl

theorem RawPart00190_size (b : Nat) (hb : b<32) : (rawPart00190Lookup b).size=min 256 (1562275-256*(6080+b)) := by
  by_cases hc : b<23
  ·
    by_cases h11 : b<11
    ·
      by_cases h5 : b<5
      ·
        by_cases h2 : b<2
        ·
          by_cases h1 : b<1
          ·
            have he : b=0 := by omega
            subst b
            change rawFrame00Block6080.size=min 256 (1562275-256*(6080+0))
            have he : min 256 (1562275-256*(6080+0))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame00Block6080_size_checked
          ·
            have he : b=1 := by omega
            subst b
            change rawFrame00Block6081.size=min 256 (1562275-256*(6080+1))
            have he : min 256 (1562275-256*(6080+1))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame00Block6081_size_checked
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change rawFrame00Block6082.size=min 256 (1562275-256*(6080+2))
            have he : min 256 (1562275-256*(6080+2))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame00Block6082_size_checked
          ·
            by_cases h4 : b<4
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block6083.size=min 256 (1562275-256*(6080+3))
              have he : min 256 (1562275-256*(6080+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6083_size_checked
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block6084.size=min 256 (1562275-256*(6080+4))
              have he : min 256 (1562275-256*(6080+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6084_size_checked
      ·
        by_cases h8 : b<8
        ·
          by_cases h6 : b<6
          ·
            have he : b=5 := by omega
            subst b
            change rawFrame00Block6085.size=min 256 (1562275-256*(6080+5))
            have he : min 256 (1562275-256*(6080+5))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame00Block6085_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block6086.size=min 256 (1562275-256*(6080+6))
              have he : min 256 (1562275-256*(6080+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6086_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block6087.size=min 256 (1562275-256*(6080+7))
              have he : min 256 (1562275-256*(6080+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6087_size_checked
        ·
          by_cases h9 : b<9
          ·
            have he : b=8 := by omega
            subst b
            change rawFrame00Block6088.size=min 256 (1562275-256*(6080+8))
            have he : min 256 (1562275-256*(6080+8))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame00Block6088_size_checked
          ·
            by_cases h10 : b<10
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block6089.size=min 256 (1562275-256*(6080+9))
              have he : min 256 (1562275-256*(6080+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6089_size_checked
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block6090.size=min 256 (1562275-256*(6080+10))
              have he : min 256 (1562275-256*(6080+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6090_size_checked
    ·
      by_cases h17 : b<17
      ·
        by_cases h14 : b<14
        ·
          by_cases h12 : b<12
          ·
            have he : b=11 := by omega
            subst b
            change rawFrame00Block6091.size=min 256 (1562275-256*(6080+11))
            have he : min 256 (1562275-256*(6080+11))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame00Block6091_size_checked
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block6092.size=min 256 (1562275-256*(6080+12))
              have he : min 256 (1562275-256*(6080+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6092_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block6093.size=min 256 (1562275-256*(6080+13))
              have he : min 256 (1562275-256*(6080+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6093_size_checked
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change rawFrame00Block6094.size=min 256 (1562275-256*(6080+14))
            have he : min 256 (1562275-256*(6080+14))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame00Block6094_size_checked
          ·
            by_cases h16 : b<16
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block6095.size=min 256 (1562275-256*(6080+15))
              have he : min 256 (1562275-256*(6080+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6095_size_checked
            ·
              have he : b=16 := by omega
              subst b
              change rawFrame00Block6096.size=min 256 (1562275-256*(6080+16))
              have he : min 256 (1562275-256*(6080+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6096_size_checked
      ·
        by_cases h20 : b<20
        ·
          by_cases h18 : b<18
          ·
            have he : b=17 := by omega
            subst b
            change rawFrame00Block6097.size=min 256 (1562275-256*(6080+17))
            have he : min 256 (1562275-256*(6080+17))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame00Block6097_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block6098.size=min 256 (1562275-256*(6080+18))
              have he : min 256 (1562275-256*(6080+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6098_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block6099.size=min 256 (1562275-256*(6080+19))
              have he : min 256 (1562275-256*(6080+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6099_size_checked
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change rawFrame00Block6100.size=min 256 (1562275-256*(6080+20))
            have he : min 256 (1562275-256*(6080+20))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame00Block6100_size_checked
          ·
            by_cases h22 : b<22
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block6101.size=min 256 (1562275-256*(6080+21))
              have he : min 256 (1562275-256*(6080+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6101_size_checked
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block6102.size=min 256 (1562275-256*(6080+22))
              have he : min 256 (1562275-256*(6080+22))=163 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6102_size_checked
  ·
    have he : 1562275≤256*(6080+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00190Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00190_boundary (b : Nat) (hb : b<32) (hpos : 0<6080+b) (hactive : 256*(6080+b)<1562275) :
    ((if b=0 then rawPart00190Previous else rawPart00190Lookup (b-1))[255]!).singletonWord <
      ((rawPart00190Lookup b)[0]!).singletonWord := by
  have hc : b<23 := by omega
  by_cases h11 : b<11
  ·
    by_cases h5 : b<5
    ·
      by_cases h2 : b<2
      ·
        by_cases h1 : b<1
        ·
          have he : b=0 := by omega
          subst b
          change (rawFrame00Block6079[255]!).singletonWord<(rawFrame00Block6080[0]!).singletonWord
          have hs : rawFrame00Block6079.size=256 := beq_iff_eq.mp rawFrame00Block6079_size_checked
          have hh := of_decide_eq_true rawFrame00Block6080_boundary_checked
          simpa only [hs] using hh
        ·
          have he : b=1 := by omega
          subst b
          change (rawFrame00Block6080[255]!).singletonWord<(rawFrame00Block6081[0]!).singletonWord
          have hs : rawFrame00Block6080.size=256 := beq_iff_eq.mp rawFrame00Block6080_size_checked
          have hh := of_decide_eq_true rawFrame00Block6081_boundary_checked
          simpa only [hs] using hh
      ·
        by_cases h3 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change (rawFrame00Block6081[255]!).singletonWord<(rawFrame00Block6082[0]!).singletonWord
          have hs : rawFrame00Block6081.size=256 := beq_iff_eq.mp rawFrame00Block6081_size_checked
          have hh := of_decide_eq_true rawFrame00Block6082_boundary_checked
          simpa only [hs] using hh
        ·
          by_cases h4 : b<4
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block6082[255]!).singletonWord<(rawFrame00Block6083[0]!).singletonWord
            have hs : rawFrame00Block6082.size=256 := beq_iff_eq.mp rawFrame00Block6082_size_checked
            have hh := of_decide_eq_true rawFrame00Block6083_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block6083[255]!).singletonWord<(rawFrame00Block6084[0]!).singletonWord
            have hs : rawFrame00Block6083.size=256 := beq_iff_eq.mp rawFrame00Block6083_size_checked
            have hh := of_decide_eq_true rawFrame00Block6084_boundary_checked
            simpa only [hs] using hh
    ·
      by_cases h8 : b<8
      ·
        by_cases h6 : b<6
        ·
          have he : b=5 := by omega
          subst b
          change (rawFrame00Block6084[255]!).singletonWord<(rawFrame00Block6085[0]!).singletonWord
          have hs : rawFrame00Block6084.size=256 := beq_iff_eq.mp rawFrame00Block6084_size_checked
          have hh := of_decide_eq_true rawFrame00Block6085_boundary_checked
          simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block6085[255]!).singletonWord<(rawFrame00Block6086[0]!).singletonWord
            have hs : rawFrame00Block6085.size=256 := beq_iff_eq.mp rawFrame00Block6085_size_checked
            have hh := of_decide_eq_true rawFrame00Block6086_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block6086[255]!).singletonWord<(rawFrame00Block6087[0]!).singletonWord
            have hs : rawFrame00Block6086.size=256 := beq_iff_eq.mp rawFrame00Block6086_size_checked
            have hh := of_decide_eq_true rawFrame00Block6087_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h9 : b<9
        ·
          have he : b=8 := by omega
          subst b
          change (rawFrame00Block6087[255]!).singletonWord<(rawFrame00Block6088[0]!).singletonWord
          have hs : rawFrame00Block6087.size=256 := beq_iff_eq.mp rawFrame00Block6087_size_checked
          have hh := of_decide_eq_true rawFrame00Block6088_boundary_checked
          simpa only [hs] using hh
        ·
          by_cases h10 : b<10
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block6088[255]!).singletonWord<(rawFrame00Block6089[0]!).singletonWord
            have hs : rawFrame00Block6088.size=256 := beq_iff_eq.mp rawFrame00Block6088_size_checked
            have hh := of_decide_eq_true rawFrame00Block6089_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block6089[255]!).singletonWord<(rawFrame00Block6090[0]!).singletonWord
            have hs : rawFrame00Block6089.size=256 := beq_iff_eq.mp rawFrame00Block6089_size_checked
            have hh := of_decide_eq_true rawFrame00Block6090_boundary_checked
            simpa only [hs] using hh
  ·
    by_cases h17 : b<17
    ·
      by_cases h14 : b<14
      ·
        by_cases h12 : b<12
        ·
          have he : b=11 := by omega
          subst b
          change (rawFrame00Block6090[255]!).singletonWord<(rawFrame00Block6091[0]!).singletonWord
          have hs : rawFrame00Block6090.size=256 := beq_iff_eq.mp rawFrame00Block6090_size_checked
          have hh := of_decide_eq_true rawFrame00Block6091_boundary_checked
          simpa only [hs] using hh
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block6091[255]!).singletonWord<(rawFrame00Block6092[0]!).singletonWord
            have hs : rawFrame00Block6091.size=256 := beq_iff_eq.mp rawFrame00Block6091_size_checked
            have hh := of_decide_eq_true rawFrame00Block6092_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block6092[255]!).singletonWord<(rawFrame00Block6093[0]!).singletonWord
            have hs : rawFrame00Block6092.size=256 := beq_iff_eq.mp rawFrame00Block6092_size_checked
            have hh := of_decide_eq_true rawFrame00Block6093_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h15 : b<15
        ·
          have he : b=14 := by omega
          subst b
          change (rawFrame00Block6093[255]!).singletonWord<(rawFrame00Block6094[0]!).singletonWord
          have hs : rawFrame00Block6093.size=256 := beq_iff_eq.mp rawFrame00Block6093_size_checked
          have hh := of_decide_eq_true rawFrame00Block6094_boundary_checked
          simpa only [hs] using hh
        ·
          by_cases h16 : b<16
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block6094[255]!).singletonWord<(rawFrame00Block6095[0]!).singletonWord
            have hs : rawFrame00Block6094.size=256 := beq_iff_eq.mp rawFrame00Block6094_size_checked
            have hh := of_decide_eq_true rawFrame00Block6095_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=16 := by omega
            subst b
            change (rawFrame00Block6095[255]!).singletonWord<(rawFrame00Block6096[0]!).singletonWord
            have hs : rawFrame00Block6095.size=256 := beq_iff_eq.mp rawFrame00Block6095_size_checked
            have hh := of_decide_eq_true rawFrame00Block6096_boundary_checked
            simpa only [hs] using hh
    ·
      by_cases h20 : b<20
      ·
        by_cases h18 : b<18
        ·
          have he : b=17 := by omega
          subst b
          change (rawFrame00Block6096[255]!).singletonWord<(rawFrame00Block6097[0]!).singletonWord
          have hs : rawFrame00Block6096.size=256 := beq_iff_eq.mp rawFrame00Block6096_size_checked
          have hh := of_decide_eq_true rawFrame00Block6097_boundary_checked
          simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block6097[255]!).singletonWord<(rawFrame00Block6098[0]!).singletonWord
            have hs : rawFrame00Block6097.size=256 := beq_iff_eq.mp rawFrame00Block6097_size_checked
            have hh := of_decide_eq_true rawFrame00Block6098_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block6098[255]!).singletonWord<(rawFrame00Block6099[0]!).singletonWord
            have hs : rawFrame00Block6098.size=256 := beq_iff_eq.mp rawFrame00Block6098_size_checked
            have hh := of_decide_eq_true rawFrame00Block6099_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h21 : b<21
        ·
          have he : b=20 := by omega
          subst b
          change (rawFrame00Block6099[255]!).singletonWord<(rawFrame00Block6100[0]!).singletonWord
          have hs : rawFrame00Block6099.size=256 := beq_iff_eq.mp rawFrame00Block6099_size_checked
          have hh := of_decide_eq_true rawFrame00Block6100_boundary_checked
          simpa only [hs] using hh
        ·
          by_cases h22 : b<22
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block6100[255]!).singletonWord<(rawFrame00Block6101[0]!).singletonWord
            have hs : rawFrame00Block6100.size=256 := beq_iff_eq.mp rawFrame00Block6100_size_checked
            have hh := of_decide_eq_true rawFrame00Block6101_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block6101[255]!).singletonWord<(rawFrame00Block6102[0]!).singletonWord
            have hs : rawFrame00Block6101.size=256 := beq_iff_eq.mp rawFrame00Block6101_size_checked
            have hh := of_decide_eq_true rawFrame00Block6102_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00190_checked
#print axioms RawPart00190_size
#print axioms RawPart00190_boundary

end TanukiP62.RawSyndromeCover.CertificateData
