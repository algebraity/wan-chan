import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart10003Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part003Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part002Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart10003_checked (b : Nat) : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (rawPart10003Lookup b)=true := by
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
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0096=true
              exact rawFrame10Block0096_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0097=true
              exact rawFrame10Block0097_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0098=true
              exact rawFrame10Block0098_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0099=true
              exact rawFrame10Block0099_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0100=true
              exact rawFrame10Block0100_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0101=true
              exact rawFrame10Block0101_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0102=true
              exact rawFrame10Block0102_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0103=true
              exact rawFrame10Block0103_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0104=true
              exact rawFrame10Block0104_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0105=true
              exact rawFrame10Block0105_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0106=true
              exact rawFrame10Block0106_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0107=true
              exact rawFrame10Block0107_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0108=true
              exact rawFrame10Block0108_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0109=true
              exact rawFrame10Block0109_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0110=true
              exact rawFrame10Block0110_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0111=true
              exact rawFrame10Block0111_checked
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
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0112=true
              exact rawFrame10Block0112_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0113=true
              exact rawFrame10Block0113_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0114=true
              exact rawFrame10Block0114_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0115=true
              exact rawFrame10Block0115_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0116=true
              exact rawFrame10Block0116_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0117=true
              exact rawFrame10Block0117_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0118=true
              exact rawFrame10Block0118_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0119=true
              exact rawFrame10Block0119_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0120=true
              exact rawFrame10Block0120_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0121=true
              exact rawFrame10Block0121_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0122=true
              exact rawFrame10Block0122_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0123=true
              exact rawFrame10Block0123_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0124=true
              exact rawFrame10Block0124_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0125=true
              exact rawFrame10Block0125_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0126=true
              exact rawFrame10Block0126_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0127=true
              exact rawFrame10Block0127_checked
  ·
    change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (rawPart10003Lookup b)=true
    rw [show rawPart10003Lookup b=#[] by simp only [rawPart10003Lookup,if_neg hc]]
    rfl

theorem RawPart10003_size (b : Nat) (hb : b<32) : (rawPart10003Lookup b).size=min 256 (53130-256*(96+b)) := by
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
              change rawFrame10Block0096.size=min 256 (53130-256*(96+0))
              have he : min 256 (53130-256*(96+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0096_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame10Block0097.size=min 256 (53130-256*(96+1))
              have he : min 256 (53130-256*(96+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0097_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame10Block0098.size=min 256 (53130-256*(96+2))
              have he : min 256 (53130-256*(96+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0098_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame10Block0099.size=min 256 (53130-256*(96+3))
              have he : min 256 (53130-256*(96+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0099_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame10Block0100.size=min 256 (53130-256*(96+4))
              have he : min 256 (53130-256*(96+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0100_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame10Block0101.size=min 256 (53130-256*(96+5))
              have he : min 256 (53130-256*(96+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0101_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame10Block0102.size=min 256 (53130-256*(96+6))
              have he : min 256 (53130-256*(96+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0102_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame10Block0103.size=min 256 (53130-256*(96+7))
              have he : min 256 (53130-256*(96+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0103_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame10Block0104.size=min 256 (53130-256*(96+8))
              have he : min 256 (53130-256*(96+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0104_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame10Block0105.size=min 256 (53130-256*(96+9))
              have he : min 256 (53130-256*(96+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0105_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame10Block0106.size=min 256 (53130-256*(96+10))
              have he : min 256 (53130-256*(96+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0106_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame10Block0107.size=min 256 (53130-256*(96+11))
              have he : min 256 (53130-256*(96+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0107_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame10Block0108.size=min 256 (53130-256*(96+12))
              have he : min 256 (53130-256*(96+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0108_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame10Block0109.size=min 256 (53130-256*(96+13))
              have he : min 256 (53130-256*(96+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0109_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame10Block0110.size=min 256 (53130-256*(96+14))
              have he : min 256 (53130-256*(96+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0110_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame10Block0111.size=min 256 (53130-256*(96+15))
              have he : min 256 (53130-256*(96+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0111_size_checked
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
              change rawFrame10Block0112.size=min 256 (53130-256*(96+16))
              have he : min 256 (53130-256*(96+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0112_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame10Block0113.size=min 256 (53130-256*(96+17))
              have he : min 256 (53130-256*(96+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0113_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame10Block0114.size=min 256 (53130-256*(96+18))
              have he : min 256 (53130-256*(96+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0114_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame10Block0115.size=min 256 (53130-256*(96+19))
              have he : min 256 (53130-256*(96+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0115_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame10Block0116.size=min 256 (53130-256*(96+20))
              have he : min 256 (53130-256*(96+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0116_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame10Block0117.size=min 256 (53130-256*(96+21))
              have he : min 256 (53130-256*(96+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0117_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame10Block0118.size=min 256 (53130-256*(96+22))
              have he : min 256 (53130-256*(96+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0118_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame10Block0119.size=min 256 (53130-256*(96+23))
              have he : min 256 (53130-256*(96+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0119_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame10Block0120.size=min 256 (53130-256*(96+24))
              have he : min 256 (53130-256*(96+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0120_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame10Block0121.size=min 256 (53130-256*(96+25))
              have he : min 256 (53130-256*(96+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0121_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame10Block0122.size=min 256 (53130-256*(96+26))
              have he : min 256 (53130-256*(96+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0122_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame10Block0123.size=min 256 (53130-256*(96+27))
              have he : min 256 (53130-256*(96+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0123_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame10Block0124.size=min 256 (53130-256*(96+28))
              have he : min 256 (53130-256*(96+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0124_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame10Block0125.size=min 256 (53130-256*(96+29))
              have he : min 256 (53130-256*(96+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0125_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame10Block0126.size=min 256 (53130-256*(96+30))
              have he : min 256 (53130-256*(96+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0126_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame10Block0127.size=min 256 (53130-256*(96+31))
              have he : min 256 (53130-256*(96+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame10Block0127_size_checked
  ·
    have he : 53130≤256*(96+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart10003Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart10003_boundary (b : Nat) (hb : b<32) (hpos : 0<96+b) (hactive : 256*(96+b)<53130) :
    ((if b=0 then rawPart10003Previous else rawPart10003Lookup (b-1))[255]!).singletonWord <
      ((rawPart10003Lookup b)[0]!).singletonWord := by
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
            change (rawFrame10Block0095[255]!).singletonWord<(rawFrame10Block0096[0]!).singletonWord
            have hs : rawFrame10Block0095.size=256 := beq_iff_eq.mp rawFrame10Block0095_size_checked
            have hh := of_decide_eq_true rawFrame10Block0096_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame10Block0096[255]!).singletonWord<(rawFrame10Block0097[0]!).singletonWord
            have hs : rawFrame10Block0096.size=256 := beq_iff_eq.mp rawFrame10Block0096_size_checked
            have hh := of_decide_eq_true rawFrame10Block0097_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame10Block0097[255]!).singletonWord<(rawFrame10Block0098[0]!).singletonWord
            have hs : rawFrame10Block0097.size=256 := beq_iff_eq.mp rawFrame10Block0097_size_checked
            have hh := of_decide_eq_true rawFrame10Block0098_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame10Block0098[255]!).singletonWord<(rawFrame10Block0099[0]!).singletonWord
            have hs : rawFrame10Block0098.size=256 := beq_iff_eq.mp rawFrame10Block0098_size_checked
            have hh := of_decide_eq_true rawFrame10Block0099_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame10Block0099[255]!).singletonWord<(rawFrame10Block0100[0]!).singletonWord
            have hs : rawFrame10Block0099.size=256 := beq_iff_eq.mp rawFrame10Block0099_size_checked
            have hh := of_decide_eq_true rawFrame10Block0100_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame10Block0100[255]!).singletonWord<(rawFrame10Block0101[0]!).singletonWord
            have hs : rawFrame10Block0100.size=256 := beq_iff_eq.mp rawFrame10Block0100_size_checked
            have hh := of_decide_eq_true rawFrame10Block0101_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame10Block0101[255]!).singletonWord<(rawFrame10Block0102[0]!).singletonWord
            have hs : rawFrame10Block0101.size=256 := beq_iff_eq.mp rawFrame10Block0101_size_checked
            have hh := of_decide_eq_true rawFrame10Block0102_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame10Block0102[255]!).singletonWord<(rawFrame10Block0103[0]!).singletonWord
            have hs : rawFrame10Block0102.size=256 := beq_iff_eq.mp rawFrame10Block0102_size_checked
            have hh := of_decide_eq_true rawFrame10Block0103_boundary_checked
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
            change (rawFrame10Block0103[255]!).singletonWord<(rawFrame10Block0104[0]!).singletonWord
            have hs : rawFrame10Block0103.size=256 := beq_iff_eq.mp rawFrame10Block0103_size_checked
            have hh := of_decide_eq_true rawFrame10Block0104_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame10Block0104[255]!).singletonWord<(rawFrame10Block0105[0]!).singletonWord
            have hs : rawFrame10Block0104.size=256 := beq_iff_eq.mp rawFrame10Block0104_size_checked
            have hh := of_decide_eq_true rawFrame10Block0105_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame10Block0105[255]!).singletonWord<(rawFrame10Block0106[0]!).singletonWord
            have hs : rawFrame10Block0105.size=256 := beq_iff_eq.mp rawFrame10Block0105_size_checked
            have hh := of_decide_eq_true rawFrame10Block0106_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame10Block0106[255]!).singletonWord<(rawFrame10Block0107[0]!).singletonWord
            have hs : rawFrame10Block0106.size=256 := beq_iff_eq.mp rawFrame10Block0106_size_checked
            have hh := of_decide_eq_true rawFrame10Block0107_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame10Block0107[255]!).singletonWord<(rawFrame10Block0108[0]!).singletonWord
            have hs : rawFrame10Block0107.size=256 := beq_iff_eq.mp rawFrame10Block0107_size_checked
            have hh := of_decide_eq_true rawFrame10Block0108_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame10Block0108[255]!).singletonWord<(rawFrame10Block0109[0]!).singletonWord
            have hs : rawFrame10Block0108.size=256 := beq_iff_eq.mp rawFrame10Block0108_size_checked
            have hh := of_decide_eq_true rawFrame10Block0109_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame10Block0109[255]!).singletonWord<(rawFrame10Block0110[0]!).singletonWord
            have hs : rawFrame10Block0109.size=256 := beq_iff_eq.mp rawFrame10Block0109_size_checked
            have hh := of_decide_eq_true rawFrame10Block0110_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame10Block0110[255]!).singletonWord<(rawFrame10Block0111[0]!).singletonWord
            have hs : rawFrame10Block0110.size=256 := beq_iff_eq.mp rawFrame10Block0110_size_checked
            have hh := of_decide_eq_true rawFrame10Block0111_boundary_checked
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
            change (rawFrame10Block0111[255]!).singletonWord<(rawFrame10Block0112[0]!).singletonWord
            have hs : rawFrame10Block0111.size=256 := beq_iff_eq.mp rawFrame10Block0111_size_checked
            have hh := of_decide_eq_true rawFrame10Block0112_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame10Block0112[255]!).singletonWord<(rawFrame10Block0113[0]!).singletonWord
            have hs : rawFrame10Block0112.size=256 := beq_iff_eq.mp rawFrame10Block0112_size_checked
            have hh := of_decide_eq_true rawFrame10Block0113_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame10Block0113[255]!).singletonWord<(rawFrame10Block0114[0]!).singletonWord
            have hs : rawFrame10Block0113.size=256 := beq_iff_eq.mp rawFrame10Block0113_size_checked
            have hh := of_decide_eq_true rawFrame10Block0114_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame10Block0114[255]!).singletonWord<(rawFrame10Block0115[0]!).singletonWord
            have hs : rawFrame10Block0114.size=256 := beq_iff_eq.mp rawFrame10Block0114_size_checked
            have hh := of_decide_eq_true rawFrame10Block0115_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame10Block0115[255]!).singletonWord<(rawFrame10Block0116[0]!).singletonWord
            have hs : rawFrame10Block0115.size=256 := beq_iff_eq.mp rawFrame10Block0115_size_checked
            have hh := of_decide_eq_true rawFrame10Block0116_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame10Block0116[255]!).singletonWord<(rawFrame10Block0117[0]!).singletonWord
            have hs : rawFrame10Block0116.size=256 := beq_iff_eq.mp rawFrame10Block0116_size_checked
            have hh := of_decide_eq_true rawFrame10Block0117_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame10Block0117[255]!).singletonWord<(rawFrame10Block0118[0]!).singletonWord
            have hs : rawFrame10Block0117.size=256 := beq_iff_eq.mp rawFrame10Block0117_size_checked
            have hh := of_decide_eq_true rawFrame10Block0118_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame10Block0118[255]!).singletonWord<(rawFrame10Block0119[0]!).singletonWord
            have hs : rawFrame10Block0118.size=256 := beq_iff_eq.mp rawFrame10Block0118_size_checked
            have hh := of_decide_eq_true rawFrame10Block0119_boundary_checked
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
            change (rawFrame10Block0119[255]!).singletonWord<(rawFrame10Block0120[0]!).singletonWord
            have hs : rawFrame10Block0119.size=256 := beq_iff_eq.mp rawFrame10Block0119_size_checked
            have hh := of_decide_eq_true rawFrame10Block0120_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame10Block0120[255]!).singletonWord<(rawFrame10Block0121[0]!).singletonWord
            have hs : rawFrame10Block0120.size=256 := beq_iff_eq.mp rawFrame10Block0120_size_checked
            have hh := of_decide_eq_true rawFrame10Block0121_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame10Block0121[255]!).singletonWord<(rawFrame10Block0122[0]!).singletonWord
            have hs : rawFrame10Block0121.size=256 := beq_iff_eq.mp rawFrame10Block0121_size_checked
            have hh := of_decide_eq_true rawFrame10Block0122_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame10Block0122[255]!).singletonWord<(rawFrame10Block0123[0]!).singletonWord
            have hs : rawFrame10Block0122.size=256 := beq_iff_eq.mp rawFrame10Block0122_size_checked
            have hh := of_decide_eq_true rawFrame10Block0123_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame10Block0123[255]!).singletonWord<(rawFrame10Block0124[0]!).singletonWord
            have hs : rawFrame10Block0123.size=256 := beq_iff_eq.mp rawFrame10Block0123_size_checked
            have hh := of_decide_eq_true rawFrame10Block0124_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame10Block0124[255]!).singletonWord<(rawFrame10Block0125[0]!).singletonWord
            have hs : rawFrame10Block0124.size=256 := beq_iff_eq.mp rawFrame10Block0124_size_checked
            have hh := of_decide_eq_true rawFrame10Block0125_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame10Block0125[255]!).singletonWord<(rawFrame10Block0126[0]!).singletonWord
            have hs : rawFrame10Block0125.size=256 := beq_iff_eq.mp rawFrame10Block0125_size_checked
            have hh := of_decide_eq_true rawFrame10Block0126_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame10Block0126[255]!).singletonWord<(rawFrame10Block0127[0]!).singletonWord
            have hs : rawFrame10Block0126.size=256 := beq_iff_eq.mp rawFrame10Block0126_size_checked
            have hh := of_decide_eq_true rawFrame10Block0127_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart10003_checked
#print axioms RawPart10003_size
#print axioms RawPart10003_boundary

end TanukiP62.RawSyndromeCover.CertificateData
