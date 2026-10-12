import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00009Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part009Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part008Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00009_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00009Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0288=true
              exact rawFrame00Block0288_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0289=true
              exact rawFrame00Block0289_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0290=true
              exact rawFrame00Block0290_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0291=true
              exact rawFrame00Block0291_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0292=true
              exact rawFrame00Block0292_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0293=true
              exact rawFrame00Block0293_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0294=true
              exact rawFrame00Block0294_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0295=true
              exact rawFrame00Block0295_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0296=true
              exact rawFrame00Block0296_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0297=true
              exact rawFrame00Block0297_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0298=true
              exact rawFrame00Block0298_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0299=true
              exact rawFrame00Block0299_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0300=true
              exact rawFrame00Block0300_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0301=true
              exact rawFrame00Block0301_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0302=true
              exact rawFrame00Block0302_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0303=true
              exact rawFrame00Block0303_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0304=true
              exact rawFrame00Block0304_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0305=true
              exact rawFrame00Block0305_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0306=true
              exact rawFrame00Block0306_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0307=true
              exact rawFrame00Block0307_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0308=true
              exact rawFrame00Block0308_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0309=true
              exact rawFrame00Block0309_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0310=true
              exact rawFrame00Block0310_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0311=true
              exact rawFrame00Block0311_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0312=true
              exact rawFrame00Block0312_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0313=true
              exact rawFrame00Block0313_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0314=true
              exact rawFrame00Block0314_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0315=true
              exact rawFrame00Block0315_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0316=true
              exact rawFrame00Block0316_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0317=true
              exact rawFrame00Block0317_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0318=true
              exact rawFrame00Block0318_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0319=true
              exact rawFrame00Block0319_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00009Lookup b)=true
    rw [show rawPart00009Lookup b=#[] by simp only [rawPart00009Lookup,if_neg hc]]
    rfl

theorem RawPart00009_size (b : Nat) (hb : b<32) : (rawPart00009Lookup b).size=min 256 (1562275-256*(288+b)) := by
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
              change rawFrame00Block0288.size=min 256 (1562275-256*(288+0))
              have he : min 256 (1562275-256*(288+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0288_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0289.size=min 256 (1562275-256*(288+1))
              have he : min 256 (1562275-256*(288+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0289_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0290.size=min 256 (1562275-256*(288+2))
              have he : min 256 (1562275-256*(288+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0290_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0291.size=min 256 (1562275-256*(288+3))
              have he : min 256 (1562275-256*(288+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0291_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0292.size=min 256 (1562275-256*(288+4))
              have he : min 256 (1562275-256*(288+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0292_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0293.size=min 256 (1562275-256*(288+5))
              have he : min 256 (1562275-256*(288+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0293_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0294.size=min 256 (1562275-256*(288+6))
              have he : min 256 (1562275-256*(288+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0294_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0295.size=min 256 (1562275-256*(288+7))
              have he : min 256 (1562275-256*(288+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0295_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0296.size=min 256 (1562275-256*(288+8))
              have he : min 256 (1562275-256*(288+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0296_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0297.size=min 256 (1562275-256*(288+9))
              have he : min 256 (1562275-256*(288+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0297_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0298.size=min 256 (1562275-256*(288+10))
              have he : min 256 (1562275-256*(288+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0298_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0299.size=min 256 (1562275-256*(288+11))
              have he : min 256 (1562275-256*(288+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0299_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0300.size=min 256 (1562275-256*(288+12))
              have he : min 256 (1562275-256*(288+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0300_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0301.size=min 256 (1562275-256*(288+13))
              have he : min 256 (1562275-256*(288+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0301_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0302.size=min 256 (1562275-256*(288+14))
              have he : min 256 (1562275-256*(288+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0302_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0303.size=min 256 (1562275-256*(288+15))
              have he : min 256 (1562275-256*(288+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0303_size_checked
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
              change rawFrame00Block0304.size=min 256 (1562275-256*(288+16))
              have he : min 256 (1562275-256*(288+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0304_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0305.size=min 256 (1562275-256*(288+17))
              have he : min 256 (1562275-256*(288+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0305_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0306.size=min 256 (1562275-256*(288+18))
              have he : min 256 (1562275-256*(288+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0306_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0307.size=min 256 (1562275-256*(288+19))
              have he : min 256 (1562275-256*(288+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0307_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0308.size=min 256 (1562275-256*(288+20))
              have he : min 256 (1562275-256*(288+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0308_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0309.size=min 256 (1562275-256*(288+21))
              have he : min 256 (1562275-256*(288+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0309_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0310.size=min 256 (1562275-256*(288+22))
              have he : min 256 (1562275-256*(288+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0310_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0311.size=min 256 (1562275-256*(288+23))
              have he : min 256 (1562275-256*(288+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0311_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0312.size=min 256 (1562275-256*(288+24))
              have he : min 256 (1562275-256*(288+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0312_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0313.size=min 256 (1562275-256*(288+25))
              have he : min 256 (1562275-256*(288+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0313_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0314.size=min 256 (1562275-256*(288+26))
              have he : min 256 (1562275-256*(288+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0314_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0315.size=min 256 (1562275-256*(288+27))
              have he : min 256 (1562275-256*(288+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0315_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0316.size=min 256 (1562275-256*(288+28))
              have he : min 256 (1562275-256*(288+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0316_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0317.size=min 256 (1562275-256*(288+29))
              have he : min 256 (1562275-256*(288+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0317_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0318.size=min 256 (1562275-256*(288+30))
              have he : min 256 (1562275-256*(288+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0318_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0319.size=min 256 (1562275-256*(288+31))
              have he : min 256 (1562275-256*(288+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0319_size_checked
  ·
    have he : 1562275≤256*(288+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00009Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00009_boundary (b : Nat) (hb : b<32) (hpos : 0<288+b) (hactive : 256*(288+b)<1562275) :
    ((if b=0 then rawPart00009Previous else rawPart00009Lookup (b-1))[255]!).singletonWord <
      ((rawPart00009Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0287[255]!).singletonWord<(rawFrame00Block0288[0]!).singletonWord
            have hs : rawFrame00Block0287.size=256 := beq_iff_eq.mp rawFrame00Block0287_size_checked
            have hh := of_decide_eq_true rawFrame00Block0288_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0288[255]!).singletonWord<(rawFrame00Block0289[0]!).singletonWord
            have hs : rawFrame00Block0288.size=256 := beq_iff_eq.mp rawFrame00Block0288_size_checked
            have hh := of_decide_eq_true rawFrame00Block0289_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0289[255]!).singletonWord<(rawFrame00Block0290[0]!).singletonWord
            have hs : rawFrame00Block0289.size=256 := beq_iff_eq.mp rawFrame00Block0289_size_checked
            have hh := of_decide_eq_true rawFrame00Block0290_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0290[255]!).singletonWord<(rawFrame00Block0291[0]!).singletonWord
            have hs : rawFrame00Block0290.size=256 := beq_iff_eq.mp rawFrame00Block0290_size_checked
            have hh := of_decide_eq_true rawFrame00Block0291_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0291[255]!).singletonWord<(rawFrame00Block0292[0]!).singletonWord
            have hs : rawFrame00Block0291.size=256 := beq_iff_eq.mp rawFrame00Block0291_size_checked
            have hh := of_decide_eq_true rawFrame00Block0292_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0292[255]!).singletonWord<(rawFrame00Block0293[0]!).singletonWord
            have hs : rawFrame00Block0292.size=256 := beq_iff_eq.mp rawFrame00Block0292_size_checked
            have hh := of_decide_eq_true rawFrame00Block0293_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0293[255]!).singletonWord<(rawFrame00Block0294[0]!).singletonWord
            have hs : rawFrame00Block0293.size=256 := beq_iff_eq.mp rawFrame00Block0293_size_checked
            have hh := of_decide_eq_true rawFrame00Block0294_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0294[255]!).singletonWord<(rawFrame00Block0295[0]!).singletonWord
            have hs : rawFrame00Block0294.size=256 := beq_iff_eq.mp rawFrame00Block0294_size_checked
            have hh := of_decide_eq_true rawFrame00Block0295_boundary_checked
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
            change (rawFrame00Block0295[255]!).singletonWord<(rawFrame00Block0296[0]!).singletonWord
            have hs : rawFrame00Block0295.size=256 := beq_iff_eq.mp rawFrame00Block0295_size_checked
            have hh := of_decide_eq_true rawFrame00Block0296_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0296[255]!).singletonWord<(rawFrame00Block0297[0]!).singletonWord
            have hs : rawFrame00Block0296.size=256 := beq_iff_eq.mp rawFrame00Block0296_size_checked
            have hh := of_decide_eq_true rawFrame00Block0297_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0297[255]!).singletonWord<(rawFrame00Block0298[0]!).singletonWord
            have hs : rawFrame00Block0297.size=256 := beq_iff_eq.mp rawFrame00Block0297_size_checked
            have hh := of_decide_eq_true rawFrame00Block0298_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0298[255]!).singletonWord<(rawFrame00Block0299[0]!).singletonWord
            have hs : rawFrame00Block0298.size=256 := beq_iff_eq.mp rawFrame00Block0298_size_checked
            have hh := of_decide_eq_true rawFrame00Block0299_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0299[255]!).singletonWord<(rawFrame00Block0300[0]!).singletonWord
            have hs : rawFrame00Block0299.size=256 := beq_iff_eq.mp rawFrame00Block0299_size_checked
            have hh := of_decide_eq_true rawFrame00Block0300_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0300[255]!).singletonWord<(rawFrame00Block0301[0]!).singletonWord
            have hs : rawFrame00Block0300.size=256 := beq_iff_eq.mp rawFrame00Block0300_size_checked
            have hh := of_decide_eq_true rawFrame00Block0301_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0301[255]!).singletonWord<(rawFrame00Block0302[0]!).singletonWord
            have hs : rawFrame00Block0301.size=256 := beq_iff_eq.mp rawFrame00Block0301_size_checked
            have hh := of_decide_eq_true rawFrame00Block0302_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0302[255]!).singletonWord<(rawFrame00Block0303[0]!).singletonWord
            have hs : rawFrame00Block0302.size=256 := beq_iff_eq.mp rawFrame00Block0302_size_checked
            have hh := of_decide_eq_true rawFrame00Block0303_boundary_checked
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
            change (rawFrame00Block0303[255]!).singletonWord<(rawFrame00Block0304[0]!).singletonWord
            have hs : rawFrame00Block0303.size=256 := beq_iff_eq.mp rawFrame00Block0303_size_checked
            have hh := of_decide_eq_true rawFrame00Block0304_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0304[255]!).singletonWord<(rawFrame00Block0305[0]!).singletonWord
            have hs : rawFrame00Block0304.size=256 := beq_iff_eq.mp rawFrame00Block0304_size_checked
            have hh := of_decide_eq_true rawFrame00Block0305_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0305[255]!).singletonWord<(rawFrame00Block0306[0]!).singletonWord
            have hs : rawFrame00Block0305.size=256 := beq_iff_eq.mp rawFrame00Block0305_size_checked
            have hh := of_decide_eq_true rawFrame00Block0306_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0306[255]!).singletonWord<(rawFrame00Block0307[0]!).singletonWord
            have hs : rawFrame00Block0306.size=256 := beq_iff_eq.mp rawFrame00Block0306_size_checked
            have hh := of_decide_eq_true rawFrame00Block0307_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0307[255]!).singletonWord<(rawFrame00Block0308[0]!).singletonWord
            have hs : rawFrame00Block0307.size=256 := beq_iff_eq.mp rawFrame00Block0307_size_checked
            have hh := of_decide_eq_true rawFrame00Block0308_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0308[255]!).singletonWord<(rawFrame00Block0309[0]!).singletonWord
            have hs : rawFrame00Block0308.size=256 := beq_iff_eq.mp rawFrame00Block0308_size_checked
            have hh := of_decide_eq_true rawFrame00Block0309_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0309[255]!).singletonWord<(rawFrame00Block0310[0]!).singletonWord
            have hs : rawFrame00Block0309.size=256 := beq_iff_eq.mp rawFrame00Block0309_size_checked
            have hh := of_decide_eq_true rawFrame00Block0310_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0310[255]!).singletonWord<(rawFrame00Block0311[0]!).singletonWord
            have hs : rawFrame00Block0310.size=256 := beq_iff_eq.mp rawFrame00Block0310_size_checked
            have hh := of_decide_eq_true rawFrame00Block0311_boundary_checked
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
            change (rawFrame00Block0311[255]!).singletonWord<(rawFrame00Block0312[0]!).singletonWord
            have hs : rawFrame00Block0311.size=256 := beq_iff_eq.mp rawFrame00Block0311_size_checked
            have hh := of_decide_eq_true rawFrame00Block0312_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0312[255]!).singletonWord<(rawFrame00Block0313[0]!).singletonWord
            have hs : rawFrame00Block0312.size=256 := beq_iff_eq.mp rawFrame00Block0312_size_checked
            have hh := of_decide_eq_true rawFrame00Block0313_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0313[255]!).singletonWord<(rawFrame00Block0314[0]!).singletonWord
            have hs : rawFrame00Block0313.size=256 := beq_iff_eq.mp rawFrame00Block0313_size_checked
            have hh := of_decide_eq_true rawFrame00Block0314_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0314[255]!).singletonWord<(rawFrame00Block0315[0]!).singletonWord
            have hs : rawFrame00Block0314.size=256 := beq_iff_eq.mp rawFrame00Block0314_size_checked
            have hh := of_decide_eq_true rawFrame00Block0315_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0315[255]!).singletonWord<(rawFrame00Block0316[0]!).singletonWord
            have hs : rawFrame00Block0315.size=256 := beq_iff_eq.mp rawFrame00Block0315_size_checked
            have hh := of_decide_eq_true rawFrame00Block0316_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0316[255]!).singletonWord<(rawFrame00Block0317[0]!).singletonWord
            have hs : rawFrame00Block0316.size=256 := beq_iff_eq.mp rawFrame00Block0316_size_checked
            have hh := of_decide_eq_true rawFrame00Block0317_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0317[255]!).singletonWord<(rawFrame00Block0318[0]!).singletonWord
            have hs : rawFrame00Block0317.size=256 := beq_iff_eq.mp rawFrame00Block0317_size_checked
            have hh := of_decide_eq_true rawFrame00Block0318_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0318[255]!).singletonWord<(rawFrame00Block0319[0]!).singletonWord
            have hs : rawFrame00Block0318.size=256 := beq_iff_eq.mp rawFrame00Block0318_size_checked
            have hh := of_decide_eq_true rawFrame00Block0319_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00009_checked
#print axioms RawPart00009_size
#print axioms RawPart00009_boundary

end TanukiP62.RawSyndromeCover.CertificateData
