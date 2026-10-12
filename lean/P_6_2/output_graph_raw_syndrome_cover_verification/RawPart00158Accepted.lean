import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00158Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part158Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part157Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00158_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00158Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5056=true
              exact rawFrame00Block5056_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5057=true
              exact rawFrame00Block5057_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5058=true
              exact rawFrame00Block5058_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5059=true
              exact rawFrame00Block5059_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5060=true
              exact rawFrame00Block5060_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5061=true
              exact rawFrame00Block5061_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5062=true
              exact rawFrame00Block5062_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5063=true
              exact rawFrame00Block5063_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5064=true
              exact rawFrame00Block5064_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5065=true
              exact rawFrame00Block5065_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5066=true
              exact rawFrame00Block5066_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5067=true
              exact rawFrame00Block5067_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5068=true
              exact rawFrame00Block5068_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5069=true
              exact rawFrame00Block5069_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5070=true
              exact rawFrame00Block5070_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5071=true
              exact rawFrame00Block5071_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5072=true
              exact rawFrame00Block5072_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5073=true
              exact rawFrame00Block5073_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5074=true
              exact rawFrame00Block5074_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5075=true
              exact rawFrame00Block5075_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5076=true
              exact rawFrame00Block5076_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5077=true
              exact rawFrame00Block5077_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5078=true
              exact rawFrame00Block5078_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5079=true
              exact rawFrame00Block5079_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5080=true
              exact rawFrame00Block5080_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5081=true
              exact rawFrame00Block5081_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5082=true
              exact rawFrame00Block5082_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5083=true
              exact rawFrame00Block5083_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5084=true
              exact rawFrame00Block5084_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5085=true
              exact rawFrame00Block5085_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5086=true
              exact rawFrame00Block5086_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5087=true
              exact rawFrame00Block5087_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00158Lookup b)=true
    rw [show rawPart00158Lookup b=#[] by simp only [rawPart00158Lookup,if_neg hc]]
    rfl

theorem RawPart00158_size (b : Nat) (hb : b<32) : (rawPart00158Lookup b).size=min 256 (1562275-256*(5056+b)) := by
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
              change rawFrame00Block5056.size=min 256 (1562275-256*(5056+0))
              have he : min 256 (1562275-256*(5056+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5056_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5057.size=min 256 (1562275-256*(5056+1))
              have he : min 256 (1562275-256*(5056+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5057_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5058.size=min 256 (1562275-256*(5056+2))
              have he : min 256 (1562275-256*(5056+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5058_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5059.size=min 256 (1562275-256*(5056+3))
              have he : min 256 (1562275-256*(5056+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5059_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5060.size=min 256 (1562275-256*(5056+4))
              have he : min 256 (1562275-256*(5056+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5060_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5061.size=min 256 (1562275-256*(5056+5))
              have he : min 256 (1562275-256*(5056+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5061_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5062.size=min 256 (1562275-256*(5056+6))
              have he : min 256 (1562275-256*(5056+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5062_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5063.size=min 256 (1562275-256*(5056+7))
              have he : min 256 (1562275-256*(5056+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5063_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5064.size=min 256 (1562275-256*(5056+8))
              have he : min 256 (1562275-256*(5056+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5064_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5065.size=min 256 (1562275-256*(5056+9))
              have he : min 256 (1562275-256*(5056+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5065_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5066.size=min 256 (1562275-256*(5056+10))
              have he : min 256 (1562275-256*(5056+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5066_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5067.size=min 256 (1562275-256*(5056+11))
              have he : min 256 (1562275-256*(5056+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5067_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5068.size=min 256 (1562275-256*(5056+12))
              have he : min 256 (1562275-256*(5056+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5068_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5069.size=min 256 (1562275-256*(5056+13))
              have he : min 256 (1562275-256*(5056+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5069_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5070.size=min 256 (1562275-256*(5056+14))
              have he : min 256 (1562275-256*(5056+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5070_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5071.size=min 256 (1562275-256*(5056+15))
              have he : min 256 (1562275-256*(5056+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5071_size_checked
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
              change rawFrame00Block5072.size=min 256 (1562275-256*(5056+16))
              have he : min 256 (1562275-256*(5056+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5072_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5073.size=min 256 (1562275-256*(5056+17))
              have he : min 256 (1562275-256*(5056+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5073_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5074.size=min 256 (1562275-256*(5056+18))
              have he : min 256 (1562275-256*(5056+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5074_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5075.size=min 256 (1562275-256*(5056+19))
              have he : min 256 (1562275-256*(5056+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5075_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5076.size=min 256 (1562275-256*(5056+20))
              have he : min 256 (1562275-256*(5056+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5076_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5077.size=min 256 (1562275-256*(5056+21))
              have he : min 256 (1562275-256*(5056+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5077_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5078.size=min 256 (1562275-256*(5056+22))
              have he : min 256 (1562275-256*(5056+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5078_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5079.size=min 256 (1562275-256*(5056+23))
              have he : min 256 (1562275-256*(5056+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5079_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5080.size=min 256 (1562275-256*(5056+24))
              have he : min 256 (1562275-256*(5056+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5080_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5081.size=min 256 (1562275-256*(5056+25))
              have he : min 256 (1562275-256*(5056+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5081_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5082.size=min 256 (1562275-256*(5056+26))
              have he : min 256 (1562275-256*(5056+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5082_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5083.size=min 256 (1562275-256*(5056+27))
              have he : min 256 (1562275-256*(5056+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5083_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5084.size=min 256 (1562275-256*(5056+28))
              have he : min 256 (1562275-256*(5056+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5084_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5085.size=min 256 (1562275-256*(5056+29))
              have he : min 256 (1562275-256*(5056+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5085_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5086.size=min 256 (1562275-256*(5056+30))
              have he : min 256 (1562275-256*(5056+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5086_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5087.size=min 256 (1562275-256*(5056+31))
              have he : min 256 (1562275-256*(5056+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5087_size_checked
  ·
    have he : 1562275≤256*(5056+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00158Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00158_boundary (b : Nat) (hb : b<32) (hpos : 0<5056+b) (hactive : 256*(5056+b)<1562275) :
    ((if b=0 then rawPart00158Previous else rawPart00158Lookup (b-1))[255]!).singletonWord <
      ((rawPart00158Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5055[255]!).singletonWord<(rawFrame00Block5056[0]!).singletonWord
            have hs : rawFrame00Block5055.size=256 := beq_iff_eq.mp rawFrame00Block5055_size_checked
            have hh := of_decide_eq_true rawFrame00Block5056_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5056[255]!).singletonWord<(rawFrame00Block5057[0]!).singletonWord
            have hs : rawFrame00Block5056.size=256 := beq_iff_eq.mp rawFrame00Block5056_size_checked
            have hh := of_decide_eq_true rawFrame00Block5057_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5057[255]!).singletonWord<(rawFrame00Block5058[0]!).singletonWord
            have hs : rawFrame00Block5057.size=256 := beq_iff_eq.mp rawFrame00Block5057_size_checked
            have hh := of_decide_eq_true rawFrame00Block5058_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5058[255]!).singletonWord<(rawFrame00Block5059[0]!).singletonWord
            have hs : rawFrame00Block5058.size=256 := beq_iff_eq.mp rawFrame00Block5058_size_checked
            have hh := of_decide_eq_true rawFrame00Block5059_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5059[255]!).singletonWord<(rawFrame00Block5060[0]!).singletonWord
            have hs : rawFrame00Block5059.size=256 := beq_iff_eq.mp rawFrame00Block5059_size_checked
            have hh := of_decide_eq_true rawFrame00Block5060_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5060[255]!).singletonWord<(rawFrame00Block5061[0]!).singletonWord
            have hs : rawFrame00Block5060.size=256 := beq_iff_eq.mp rawFrame00Block5060_size_checked
            have hh := of_decide_eq_true rawFrame00Block5061_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5061[255]!).singletonWord<(rawFrame00Block5062[0]!).singletonWord
            have hs : rawFrame00Block5061.size=256 := beq_iff_eq.mp rawFrame00Block5061_size_checked
            have hh := of_decide_eq_true rawFrame00Block5062_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5062[255]!).singletonWord<(rawFrame00Block5063[0]!).singletonWord
            have hs : rawFrame00Block5062.size=256 := beq_iff_eq.mp rawFrame00Block5062_size_checked
            have hh := of_decide_eq_true rawFrame00Block5063_boundary_checked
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
            change (rawFrame00Block5063[255]!).singletonWord<(rawFrame00Block5064[0]!).singletonWord
            have hs : rawFrame00Block5063.size=256 := beq_iff_eq.mp rawFrame00Block5063_size_checked
            have hh := of_decide_eq_true rawFrame00Block5064_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5064[255]!).singletonWord<(rawFrame00Block5065[0]!).singletonWord
            have hs : rawFrame00Block5064.size=256 := beq_iff_eq.mp rawFrame00Block5064_size_checked
            have hh := of_decide_eq_true rawFrame00Block5065_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5065[255]!).singletonWord<(rawFrame00Block5066[0]!).singletonWord
            have hs : rawFrame00Block5065.size=256 := beq_iff_eq.mp rawFrame00Block5065_size_checked
            have hh := of_decide_eq_true rawFrame00Block5066_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5066[255]!).singletonWord<(rawFrame00Block5067[0]!).singletonWord
            have hs : rawFrame00Block5066.size=256 := beq_iff_eq.mp rawFrame00Block5066_size_checked
            have hh := of_decide_eq_true rawFrame00Block5067_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5067[255]!).singletonWord<(rawFrame00Block5068[0]!).singletonWord
            have hs : rawFrame00Block5067.size=256 := beq_iff_eq.mp rawFrame00Block5067_size_checked
            have hh := of_decide_eq_true rawFrame00Block5068_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5068[255]!).singletonWord<(rawFrame00Block5069[0]!).singletonWord
            have hs : rawFrame00Block5068.size=256 := beq_iff_eq.mp rawFrame00Block5068_size_checked
            have hh := of_decide_eq_true rawFrame00Block5069_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5069[255]!).singletonWord<(rawFrame00Block5070[0]!).singletonWord
            have hs : rawFrame00Block5069.size=256 := beq_iff_eq.mp rawFrame00Block5069_size_checked
            have hh := of_decide_eq_true rawFrame00Block5070_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5070[255]!).singletonWord<(rawFrame00Block5071[0]!).singletonWord
            have hs : rawFrame00Block5070.size=256 := beq_iff_eq.mp rawFrame00Block5070_size_checked
            have hh := of_decide_eq_true rawFrame00Block5071_boundary_checked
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
            change (rawFrame00Block5071[255]!).singletonWord<(rawFrame00Block5072[0]!).singletonWord
            have hs : rawFrame00Block5071.size=256 := beq_iff_eq.mp rawFrame00Block5071_size_checked
            have hh := of_decide_eq_true rawFrame00Block5072_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5072[255]!).singletonWord<(rawFrame00Block5073[0]!).singletonWord
            have hs : rawFrame00Block5072.size=256 := beq_iff_eq.mp rawFrame00Block5072_size_checked
            have hh := of_decide_eq_true rawFrame00Block5073_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5073[255]!).singletonWord<(rawFrame00Block5074[0]!).singletonWord
            have hs : rawFrame00Block5073.size=256 := beq_iff_eq.mp rawFrame00Block5073_size_checked
            have hh := of_decide_eq_true rawFrame00Block5074_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5074[255]!).singletonWord<(rawFrame00Block5075[0]!).singletonWord
            have hs : rawFrame00Block5074.size=256 := beq_iff_eq.mp rawFrame00Block5074_size_checked
            have hh := of_decide_eq_true rawFrame00Block5075_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5075[255]!).singletonWord<(rawFrame00Block5076[0]!).singletonWord
            have hs : rawFrame00Block5075.size=256 := beq_iff_eq.mp rawFrame00Block5075_size_checked
            have hh := of_decide_eq_true rawFrame00Block5076_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5076[255]!).singletonWord<(rawFrame00Block5077[0]!).singletonWord
            have hs : rawFrame00Block5076.size=256 := beq_iff_eq.mp rawFrame00Block5076_size_checked
            have hh := of_decide_eq_true rawFrame00Block5077_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5077[255]!).singletonWord<(rawFrame00Block5078[0]!).singletonWord
            have hs : rawFrame00Block5077.size=256 := beq_iff_eq.mp rawFrame00Block5077_size_checked
            have hh := of_decide_eq_true rawFrame00Block5078_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5078[255]!).singletonWord<(rawFrame00Block5079[0]!).singletonWord
            have hs : rawFrame00Block5078.size=256 := beq_iff_eq.mp rawFrame00Block5078_size_checked
            have hh := of_decide_eq_true rawFrame00Block5079_boundary_checked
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
            change (rawFrame00Block5079[255]!).singletonWord<(rawFrame00Block5080[0]!).singletonWord
            have hs : rawFrame00Block5079.size=256 := beq_iff_eq.mp rawFrame00Block5079_size_checked
            have hh := of_decide_eq_true rawFrame00Block5080_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5080[255]!).singletonWord<(rawFrame00Block5081[0]!).singletonWord
            have hs : rawFrame00Block5080.size=256 := beq_iff_eq.mp rawFrame00Block5080_size_checked
            have hh := of_decide_eq_true rawFrame00Block5081_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5081[255]!).singletonWord<(rawFrame00Block5082[0]!).singletonWord
            have hs : rawFrame00Block5081.size=256 := beq_iff_eq.mp rawFrame00Block5081_size_checked
            have hh := of_decide_eq_true rawFrame00Block5082_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5082[255]!).singletonWord<(rawFrame00Block5083[0]!).singletonWord
            have hs : rawFrame00Block5082.size=256 := beq_iff_eq.mp rawFrame00Block5082_size_checked
            have hh := of_decide_eq_true rawFrame00Block5083_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5083[255]!).singletonWord<(rawFrame00Block5084[0]!).singletonWord
            have hs : rawFrame00Block5083.size=256 := beq_iff_eq.mp rawFrame00Block5083_size_checked
            have hh := of_decide_eq_true rawFrame00Block5084_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5084[255]!).singletonWord<(rawFrame00Block5085[0]!).singletonWord
            have hs : rawFrame00Block5084.size=256 := beq_iff_eq.mp rawFrame00Block5084_size_checked
            have hh := of_decide_eq_true rawFrame00Block5085_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5085[255]!).singletonWord<(rawFrame00Block5086[0]!).singletonWord
            have hs : rawFrame00Block5085.size=256 := beq_iff_eq.mp rawFrame00Block5085_size_checked
            have hh := of_decide_eq_true rawFrame00Block5086_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5086[255]!).singletonWord<(rawFrame00Block5087[0]!).singletonWord
            have hs : rawFrame00Block5086.size=256 := beq_iff_eq.mp rawFrame00Block5086_size_checked
            have hh := of_decide_eq_true rawFrame00Block5087_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00158_checked
#print axioms RawPart00158_size
#print axioms RawPart00158_boundary

end TanukiP62.RawSyndromeCover.CertificateData
