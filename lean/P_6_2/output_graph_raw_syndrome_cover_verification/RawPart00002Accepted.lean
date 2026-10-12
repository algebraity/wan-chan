import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00002Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part002Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part001Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00002_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00002Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0064=true
              exact rawFrame00Block0064_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0065=true
              exact rawFrame00Block0065_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0066=true
              exact rawFrame00Block0066_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0067=true
              exact rawFrame00Block0067_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0068=true
              exact rawFrame00Block0068_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0069=true
              exact rawFrame00Block0069_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0070=true
              exact rawFrame00Block0070_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0071=true
              exact rawFrame00Block0071_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0072=true
              exact rawFrame00Block0072_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0073=true
              exact rawFrame00Block0073_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0074=true
              exact rawFrame00Block0074_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0075=true
              exact rawFrame00Block0075_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0076=true
              exact rawFrame00Block0076_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0077=true
              exact rawFrame00Block0077_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0078=true
              exact rawFrame00Block0078_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0079=true
              exact rawFrame00Block0079_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0080=true
              exact rawFrame00Block0080_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0081=true
              exact rawFrame00Block0081_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0082=true
              exact rawFrame00Block0082_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0083=true
              exact rawFrame00Block0083_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0084=true
              exact rawFrame00Block0084_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0085=true
              exact rawFrame00Block0085_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0086=true
              exact rawFrame00Block0086_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0087=true
              exact rawFrame00Block0087_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0088=true
              exact rawFrame00Block0088_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0089=true
              exact rawFrame00Block0089_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0090=true
              exact rawFrame00Block0090_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0091=true
              exact rawFrame00Block0091_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0092=true
              exact rawFrame00Block0092_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0093=true
              exact rawFrame00Block0093_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0094=true
              exact rawFrame00Block0094_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0095=true
              exact rawFrame00Block0095_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00002Lookup b)=true
    rw [show rawPart00002Lookup b=#[] by simp only [rawPart00002Lookup,if_neg hc]]
    rfl

theorem RawPart00002_size (b : Nat) (hb : b<32) : (rawPart00002Lookup b).size=min 256 (1562275-256*(64+b)) := by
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
              change rawFrame00Block0064.size=min 256 (1562275-256*(64+0))
              have he : min 256 (1562275-256*(64+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0064_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0065.size=min 256 (1562275-256*(64+1))
              have he : min 256 (1562275-256*(64+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0065_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0066.size=min 256 (1562275-256*(64+2))
              have he : min 256 (1562275-256*(64+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0066_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0067.size=min 256 (1562275-256*(64+3))
              have he : min 256 (1562275-256*(64+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0067_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0068.size=min 256 (1562275-256*(64+4))
              have he : min 256 (1562275-256*(64+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0068_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0069.size=min 256 (1562275-256*(64+5))
              have he : min 256 (1562275-256*(64+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0069_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0070.size=min 256 (1562275-256*(64+6))
              have he : min 256 (1562275-256*(64+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0070_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0071.size=min 256 (1562275-256*(64+7))
              have he : min 256 (1562275-256*(64+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0071_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0072.size=min 256 (1562275-256*(64+8))
              have he : min 256 (1562275-256*(64+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0072_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0073.size=min 256 (1562275-256*(64+9))
              have he : min 256 (1562275-256*(64+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0073_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0074.size=min 256 (1562275-256*(64+10))
              have he : min 256 (1562275-256*(64+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0074_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0075.size=min 256 (1562275-256*(64+11))
              have he : min 256 (1562275-256*(64+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0075_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0076.size=min 256 (1562275-256*(64+12))
              have he : min 256 (1562275-256*(64+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0076_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0077.size=min 256 (1562275-256*(64+13))
              have he : min 256 (1562275-256*(64+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0077_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0078.size=min 256 (1562275-256*(64+14))
              have he : min 256 (1562275-256*(64+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0078_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0079.size=min 256 (1562275-256*(64+15))
              have he : min 256 (1562275-256*(64+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0079_size_checked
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
              change rawFrame00Block0080.size=min 256 (1562275-256*(64+16))
              have he : min 256 (1562275-256*(64+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0080_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0081.size=min 256 (1562275-256*(64+17))
              have he : min 256 (1562275-256*(64+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0081_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0082.size=min 256 (1562275-256*(64+18))
              have he : min 256 (1562275-256*(64+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0082_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0083.size=min 256 (1562275-256*(64+19))
              have he : min 256 (1562275-256*(64+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0083_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0084.size=min 256 (1562275-256*(64+20))
              have he : min 256 (1562275-256*(64+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0084_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0085.size=min 256 (1562275-256*(64+21))
              have he : min 256 (1562275-256*(64+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0085_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0086.size=min 256 (1562275-256*(64+22))
              have he : min 256 (1562275-256*(64+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0086_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0087.size=min 256 (1562275-256*(64+23))
              have he : min 256 (1562275-256*(64+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0087_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0088.size=min 256 (1562275-256*(64+24))
              have he : min 256 (1562275-256*(64+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0088_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0089.size=min 256 (1562275-256*(64+25))
              have he : min 256 (1562275-256*(64+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0089_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0090.size=min 256 (1562275-256*(64+26))
              have he : min 256 (1562275-256*(64+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0090_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0091.size=min 256 (1562275-256*(64+27))
              have he : min 256 (1562275-256*(64+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0091_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0092.size=min 256 (1562275-256*(64+28))
              have he : min 256 (1562275-256*(64+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0092_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0093.size=min 256 (1562275-256*(64+29))
              have he : min 256 (1562275-256*(64+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0093_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0094.size=min 256 (1562275-256*(64+30))
              have he : min 256 (1562275-256*(64+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0094_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0095.size=min 256 (1562275-256*(64+31))
              have he : min 256 (1562275-256*(64+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0095_size_checked
  ·
    have he : 1562275≤256*(64+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00002Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00002_boundary (b : Nat) (hb : b<32) (hpos : 0<64+b) (hactive : 256*(64+b)<1562275) :
    ((if b=0 then rawPart00002Previous else rawPart00002Lookup (b-1))[255]!).singletonWord <
      ((rawPart00002Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0063[255]!).singletonWord<(rawFrame00Block0064[0]!).singletonWord
            have hs : rawFrame00Block0063.size=256 := beq_iff_eq.mp rawFrame00Block0063_size_checked
            have hh := of_decide_eq_true rawFrame00Block0064_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0064[255]!).singletonWord<(rawFrame00Block0065[0]!).singletonWord
            have hs : rawFrame00Block0064.size=256 := beq_iff_eq.mp rawFrame00Block0064_size_checked
            have hh := of_decide_eq_true rawFrame00Block0065_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0065[255]!).singletonWord<(rawFrame00Block0066[0]!).singletonWord
            have hs : rawFrame00Block0065.size=256 := beq_iff_eq.mp rawFrame00Block0065_size_checked
            have hh := of_decide_eq_true rawFrame00Block0066_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0066[255]!).singletonWord<(rawFrame00Block0067[0]!).singletonWord
            have hs : rawFrame00Block0066.size=256 := beq_iff_eq.mp rawFrame00Block0066_size_checked
            have hh := of_decide_eq_true rawFrame00Block0067_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0067[255]!).singletonWord<(rawFrame00Block0068[0]!).singletonWord
            have hs : rawFrame00Block0067.size=256 := beq_iff_eq.mp rawFrame00Block0067_size_checked
            have hh := of_decide_eq_true rawFrame00Block0068_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0068[255]!).singletonWord<(rawFrame00Block0069[0]!).singletonWord
            have hs : rawFrame00Block0068.size=256 := beq_iff_eq.mp rawFrame00Block0068_size_checked
            have hh := of_decide_eq_true rawFrame00Block0069_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0069[255]!).singletonWord<(rawFrame00Block0070[0]!).singletonWord
            have hs : rawFrame00Block0069.size=256 := beq_iff_eq.mp rawFrame00Block0069_size_checked
            have hh := of_decide_eq_true rawFrame00Block0070_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0070[255]!).singletonWord<(rawFrame00Block0071[0]!).singletonWord
            have hs : rawFrame00Block0070.size=256 := beq_iff_eq.mp rawFrame00Block0070_size_checked
            have hh := of_decide_eq_true rawFrame00Block0071_boundary_checked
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
            change (rawFrame00Block0071[255]!).singletonWord<(rawFrame00Block0072[0]!).singletonWord
            have hs : rawFrame00Block0071.size=256 := beq_iff_eq.mp rawFrame00Block0071_size_checked
            have hh := of_decide_eq_true rawFrame00Block0072_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0072[255]!).singletonWord<(rawFrame00Block0073[0]!).singletonWord
            have hs : rawFrame00Block0072.size=256 := beq_iff_eq.mp rawFrame00Block0072_size_checked
            have hh := of_decide_eq_true rawFrame00Block0073_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0073[255]!).singletonWord<(rawFrame00Block0074[0]!).singletonWord
            have hs : rawFrame00Block0073.size=256 := beq_iff_eq.mp rawFrame00Block0073_size_checked
            have hh := of_decide_eq_true rawFrame00Block0074_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0074[255]!).singletonWord<(rawFrame00Block0075[0]!).singletonWord
            have hs : rawFrame00Block0074.size=256 := beq_iff_eq.mp rawFrame00Block0074_size_checked
            have hh := of_decide_eq_true rawFrame00Block0075_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0075[255]!).singletonWord<(rawFrame00Block0076[0]!).singletonWord
            have hs : rawFrame00Block0075.size=256 := beq_iff_eq.mp rawFrame00Block0075_size_checked
            have hh := of_decide_eq_true rawFrame00Block0076_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0076[255]!).singletonWord<(rawFrame00Block0077[0]!).singletonWord
            have hs : rawFrame00Block0076.size=256 := beq_iff_eq.mp rawFrame00Block0076_size_checked
            have hh := of_decide_eq_true rawFrame00Block0077_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0077[255]!).singletonWord<(rawFrame00Block0078[0]!).singletonWord
            have hs : rawFrame00Block0077.size=256 := beq_iff_eq.mp rawFrame00Block0077_size_checked
            have hh := of_decide_eq_true rawFrame00Block0078_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0078[255]!).singletonWord<(rawFrame00Block0079[0]!).singletonWord
            have hs : rawFrame00Block0078.size=256 := beq_iff_eq.mp rawFrame00Block0078_size_checked
            have hh := of_decide_eq_true rawFrame00Block0079_boundary_checked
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
            change (rawFrame00Block0079[255]!).singletonWord<(rawFrame00Block0080[0]!).singletonWord
            have hs : rawFrame00Block0079.size=256 := beq_iff_eq.mp rawFrame00Block0079_size_checked
            have hh := of_decide_eq_true rawFrame00Block0080_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0080[255]!).singletonWord<(rawFrame00Block0081[0]!).singletonWord
            have hs : rawFrame00Block0080.size=256 := beq_iff_eq.mp rawFrame00Block0080_size_checked
            have hh := of_decide_eq_true rawFrame00Block0081_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0081[255]!).singletonWord<(rawFrame00Block0082[0]!).singletonWord
            have hs : rawFrame00Block0081.size=256 := beq_iff_eq.mp rawFrame00Block0081_size_checked
            have hh := of_decide_eq_true rawFrame00Block0082_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0082[255]!).singletonWord<(rawFrame00Block0083[0]!).singletonWord
            have hs : rawFrame00Block0082.size=256 := beq_iff_eq.mp rawFrame00Block0082_size_checked
            have hh := of_decide_eq_true rawFrame00Block0083_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0083[255]!).singletonWord<(rawFrame00Block0084[0]!).singletonWord
            have hs : rawFrame00Block0083.size=256 := beq_iff_eq.mp rawFrame00Block0083_size_checked
            have hh := of_decide_eq_true rawFrame00Block0084_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0084[255]!).singletonWord<(rawFrame00Block0085[0]!).singletonWord
            have hs : rawFrame00Block0084.size=256 := beq_iff_eq.mp rawFrame00Block0084_size_checked
            have hh := of_decide_eq_true rawFrame00Block0085_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0085[255]!).singletonWord<(rawFrame00Block0086[0]!).singletonWord
            have hs : rawFrame00Block0085.size=256 := beq_iff_eq.mp rawFrame00Block0085_size_checked
            have hh := of_decide_eq_true rawFrame00Block0086_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0086[255]!).singletonWord<(rawFrame00Block0087[0]!).singletonWord
            have hs : rawFrame00Block0086.size=256 := beq_iff_eq.mp rawFrame00Block0086_size_checked
            have hh := of_decide_eq_true rawFrame00Block0087_boundary_checked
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
            change (rawFrame00Block0087[255]!).singletonWord<(rawFrame00Block0088[0]!).singletonWord
            have hs : rawFrame00Block0087.size=256 := beq_iff_eq.mp rawFrame00Block0087_size_checked
            have hh := of_decide_eq_true rawFrame00Block0088_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0088[255]!).singletonWord<(rawFrame00Block0089[0]!).singletonWord
            have hs : rawFrame00Block0088.size=256 := beq_iff_eq.mp rawFrame00Block0088_size_checked
            have hh := of_decide_eq_true rawFrame00Block0089_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0089[255]!).singletonWord<(rawFrame00Block0090[0]!).singletonWord
            have hs : rawFrame00Block0089.size=256 := beq_iff_eq.mp rawFrame00Block0089_size_checked
            have hh := of_decide_eq_true rawFrame00Block0090_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0090[255]!).singletonWord<(rawFrame00Block0091[0]!).singletonWord
            have hs : rawFrame00Block0090.size=256 := beq_iff_eq.mp rawFrame00Block0090_size_checked
            have hh := of_decide_eq_true rawFrame00Block0091_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0091[255]!).singletonWord<(rawFrame00Block0092[0]!).singletonWord
            have hs : rawFrame00Block0091.size=256 := beq_iff_eq.mp rawFrame00Block0091_size_checked
            have hh := of_decide_eq_true rawFrame00Block0092_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0092[255]!).singletonWord<(rawFrame00Block0093[0]!).singletonWord
            have hs : rawFrame00Block0092.size=256 := beq_iff_eq.mp rawFrame00Block0092_size_checked
            have hh := of_decide_eq_true rawFrame00Block0093_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0093[255]!).singletonWord<(rawFrame00Block0094[0]!).singletonWord
            have hs : rawFrame00Block0093.size=256 := beq_iff_eq.mp rawFrame00Block0093_size_checked
            have hh := of_decide_eq_true rawFrame00Block0094_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0094[255]!).singletonWord<(rawFrame00Block0095[0]!).singletonWord
            have hs : rawFrame00Block0094.size=256 := beq_iff_eq.mp rawFrame00Block0094_size_checked
            have hh := of_decide_eq_true rawFrame00Block0095_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00002_checked
#print axioms RawPart00002_size
#print axioms RawPart00002_boundary

end TanukiP62.RawSyndromeCover.CertificateData
