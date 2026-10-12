import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00008Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part008Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part007Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00008_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00008Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0256=true
              exact rawFrame00Block0256_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0257=true
              exact rawFrame00Block0257_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0258=true
              exact rawFrame00Block0258_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0259=true
              exact rawFrame00Block0259_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0260=true
              exact rawFrame00Block0260_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0261=true
              exact rawFrame00Block0261_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0262=true
              exact rawFrame00Block0262_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0263=true
              exact rawFrame00Block0263_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0264=true
              exact rawFrame00Block0264_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0265=true
              exact rawFrame00Block0265_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0266=true
              exact rawFrame00Block0266_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0267=true
              exact rawFrame00Block0267_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0268=true
              exact rawFrame00Block0268_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0269=true
              exact rawFrame00Block0269_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0270=true
              exact rawFrame00Block0270_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0271=true
              exact rawFrame00Block0271_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0272=true
              exact rawFrame00Block0272_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0273=true
              exact rawFrame00Block0273_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0274=true
              exact rawFrame00Block0274_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0275=true
              exact rawFrame00Block0275_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0276=true
              exact rawFrame00Block0276_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0277=true
              exact rawFrame00Block0277_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0278=true
              exact rawFrame00Block0278_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0279=true
              exact rawFrame00Block0279_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0280=true
              exact rawFrame00Block0280_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0281=true
              exact rawFrame00Block0281_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0282=true
              exact rawFrame00Block0282_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0283=true
              exact rawFrame00Block0283_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0284=true
              exact rawFrame00Block0284_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0285=true
              exact rawFrame00Block0285_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0286=true
              exact rawFrame00Block0286_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0287=true
              exact rawFrame00Block0287_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00008Lookup b)=true
    rw [show rawPart00008Lookup b=#[] by simp only [rawPart00008Lookup,if_neg hc]]
    rfl

theorem RawPart00008_size (b : Nat) (hb : b<32) : (rawPart00008Lookup b).size=min 256 (1562275-256*(256+b)) := by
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
              change rawFrame00Block0256.size=min 256 (1562275-256*(256+0))
              have he : min 256 (1562275-256*(256+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0256_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0257.size=min 256 (1562275-256*(256+1))
              have he : min 256 (1562275-256*(256+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0257_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0258.size=min 256 (1562275-256*(256+2))
              have he : min 256 (1562275-256*(256+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0258_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0259.size=min 256 (1562275-256*(256+3))
              have he : min 256 (1562275-256*(256+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0259_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0260.size=min 256 (1562275-256*(256+4))
              have he : min 256 (1562275-256*(256+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0260_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0261.size=min 256 (1562275-256*(256+5))
              have he : min 256 (1562275-256*(256+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0261_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0262.size=min 256 (1562275-256*(256+6))
              have he : min 256 (1562275-256*(256+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0262_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0263.size=min 256 (1562275-256*(256+7))
              have he : min 256 (1562275-256*(256+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0263_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0264.size=min 256 (1562275-256*(256+8))
              have he : min 256 (1562275-256*(256+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0264_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0265.size=min 256 (1562275-256*(256+9))
              have he : min 256 (1562275-256*(256+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0265_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0266.size=min 256 (1562275-256*(256+10))
              have he : min 256 (1562275-256*(256+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0266_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0267.size=min 256 (1562275-256*(256+11))
              have he : min 256 (1562275-256*(256+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0267_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0268.size=min 256 (1562275-256*(256+12))
              have he : min 256 (1562275-256*(256+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0268_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0269.size=min 256 (1562275-256*(256+13))
              have he : min 256 (1562275-256*(256+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0269_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0270.size=min 256 (1562275-256*(256+14))
              have he : min 256 (1562275-256*(256+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0270_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0271.size=min 256 (1562275-256*(256+15))
              have he : min 256 (1562275-256*(256+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0271_size_checked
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
              change rawFrame00Block0272.size=min 256 (1562275-256*(256+16))
              have he : min 256 (1562275-256*(256+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0272_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0273.size=min 256 (1562275-256*(256+17))
              have he : min 256 (1562275-256*(256+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0273_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0274.size=min 256 (1562275-256*(256+18))
              have he : min 256 (1562275-256*(256+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0274_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0275.size=min 256 (1562275-256*(256+19))
              have he : min 256 (1562275-256*(256+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0275_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0276.size=min 256 (1562275-256*(256+20))
              have he : min 256 (1562275-256*(256+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0276_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0277.size=min 256 (1562275-256*(256+21))
              have he : min 256 (1562275-256*(256+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0277_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0278.size=min 256 (1562275-256*(256+22))
              have he : min 256 (1562275-256*(256+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0278_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0279.size=min 256 (1562275-256*(256+23))
              have he : min 256 (1562275-256*(256+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0279_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0280.size=min 256 (1562275-256*(256+24))
              have he : min 256 (1562275-256*(256+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0280_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0281.size=min 256 (1562275-256*(256+25))
              have he : min 256 (1562275-256*(256+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0281_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0282.size=min 256 (1562275-256*(256+26))
              have he : min 256 (1562275-256*(256+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0282_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0283.size=min 256 (1562275-256*(256+27))
              have he : min 256 (1562275-256*(256+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0283_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0284.size=min 256 (1562275-256*(256+28))
              have he : min 256 (1562275-256*(256+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0284_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0285.size=min 256 (1562275-256*(256+29))
              have he : min 256 (1562275-256*(256+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0285_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0286.size=min 256 (1562275-256*(256+30))
              have he : min 256 (1562275-256*(256+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0286_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0287.size=min 256 (1562275-256*(256+31))
              have he : min 256 (1562275-256*(256+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0287_size_checked
  ·
    have he : 1562275≤256*(256+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00008Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00008_boundary (b : Nat) (hb : b<32) (hpos : 0<256+b) (hactive : 256*(256+b)<1562275) :
    ((if b=0 then rawPart00008Previous else rawPart00008Lookup (b-1))[255]!).singletonWord <
      ((rawPart00008Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0255[255]!).singletonWord<(rawFrame00Block0256[0]!).singletonWord
            have hs : rawFrame00Block0255.size=256 := beq_iff_eq.mp rawFrame00Block0255_size_checked
            have hh := of_decide_eq_true rawFrame00Block0256_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0256[255]!).singletonWord<(rawFrame00Block0257[0]!).singletonWord
            have hs : rawFrame00Block0256.size=256 := beq_iff_eq.mp rawFrame00Block0256_size_checked
            have hh := of_decide_eq_true rawFrame00Block0257_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0257[255]!).singletonWord<(rawFrame00Block0258[0]!).singletonWord
            have hs : rawFrame00Block0257.size=256 := beq_iff_eq.mp rawFrame00Block0257_size_checked
            have hh := of_decide_eq_true rawFrame00Block0258_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0258[255]!).singletonWord<(rawFrame00Block0259[0]!).singletonWord
            have hs : rawFrame00Block0258.size=256 := beq_iff_eq.mp rawFrame00Block0258_size_checked
            have hh := of_decide_eq_true rawFrame00Block0259_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0259[255]!).singletonWord<(rawFrame00Block0260[0]!).singletonWord
            have hs : rawFrame00Block0259.size=256 := beq_iff_eq.mp rawFrame00Block0259_size_checked
            have hh := of_decide_eq_true rawFrame00Block0260_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0260[255]!).singletonWord<(rawFrame00Block0261[0]!).singletonWord
            have hs : rawFrame00Block0260.size=256 := beq_iff_eq.mp rawFrame00Block0260_size_checked
            have hh := of_decide_eq_true rawFrame00Block0261_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0261[255]!).singletonWord<(rawFrame00Block0262[0]!).singletonWord
            have hs : rawFrame00Block0261.size=256 := beq_iff_eq.mp rawFrame00Block0261_size_checked
            have hh := of_decide_eq_true rawFrame00Block0262_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0262[255]!).singletonWord<(rawFrame00Block0263[0]!).singletonWord
            have hs : rawFrame00Block0262.size=256 := beq_iff_eq.mp rawFrame00Block0262_size_checked
            have hh := of_decide_eq_true rawFrame00Block0263_boundary_checked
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
            change (rawFrame00Block0263[255]!).singletonWord<(rawFrame00Block0264[0]!).singletonWord
            have hs : rawFrame00Block0263.size=256 := beq_iff_eq.mp rawFrame00Block0263_size_checked
            have hh := of_decide_eq_true rawFrame00Block0264_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0264[255]!).singletonWord<(rawFrame00Block0265[0]!).singletonWord
            have hs : rawFrame00Block0264.size=256 := beq_iff_eq.mp rawFrame00Block0264_size_checked
            have hh := of_decide_eq_true rawFrame00Block0265_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0265[255]!).singletonWord<(rawFrame00Block0266[0]!).singletonWord
            have hs : rawFrame00Block0265.size=256 := beq_iff_eq.mp rawFrame00Block0265_size_checked
            have hh := of_decide_eq_true rawFrame00Block0266_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0266[255]!).singletonWord<(rawFrame00Block0267[0]!).singletonWord
            have hs : rawFrame00Block0266.size=256 := beq_iff_eq.mp rawFrame00Block0266_size_checked
            have hh := of_decide_eq_true rawFrame00Block0267_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0267[255]!).singletonWord<(rawFrame00Block0268[0]!).singletonWord
            have hs : rawFrame00Block0267.size=256 := beq_iff_eq.mp rawFrame00Block0267_size_checked
            have hh := of_decide_eq_true rawFrame00Block0268_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0268[255]!).singletonWord<(rawFrame00Block0269[0]!).singletonWord
            have hs : rawFrame00Block0268.size=256 := beq_iff_eq.mp rawFrame00Block0268_size_checked
            have hh := of_decide_eq_true rawFrame00Block0269_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0269[255]!).singletonWord<(rawFrame00Block0270[0]!).singletonWord
            have hs : rawFrame00Block0269.size=256 := beq_iff_eq.mp rawFrame00Block0269_size_checked
            have hh := of_decide_eq_true rawFrame00Block0270_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0270[255]!).singletonWord<(rawFrame00Block0271[0]!).singletonWord
            have hs : rawFrame00Block0270.size=256 := beq_iff_eq.mp rawFrame00Block0270_size_checked
            have hh := of_decide_eq_true rawFrame00Block0271_boundary_checked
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
            change (rawFrame00Block0271[255]!).singletonWord<(rawFrame00Block0272[0]!).singletonWord
            have hs : rawFrame00Block0271.size=256 := beq_iff_eq.mp rawFrame00Block0271_size_checked
            have hh := of_decide_eq_true rawFrame00Block0272_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0272[255]!).singletonWord<(rawFrame00Block0273[0]!).singletonWord
            have hs : rawFrame00Block0272.size=256 := beq_iff_eq.mp rawFrame00Block0272_size_checked
            have hh := of_decide_eq_true rawFrame00Block0273_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0273[255]!).singletonWord<(rawFrame00Block0274[0]!).singletonWord
            have hs : rawFrame00Block0273.size=256 := beq_iff_eq.mp rawFrame00Block0273_size_checked
            have hh := of_decide_eq_true rawFrame00Block0274_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0274[255]!).singletonWord<(rawFrame00Block0275[0]!).singletonWord
            have hs : rawFrame00Block0274.size=256 := beq_iff_eq.mp rawFrame00Block0274_size_checked
            have hh := of_decide_eq_true rawFrame00Block0275_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0275[255]!).singletonWord<(rawFrame00Block0276[0]!).singletonWord
            have hs : rawFrame00Block0275.size=256 := beq_iff_eq.mp rawFrame00Block0275_size_checked
            have hh := of_decide_eq_true rawFrame00Block0276_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0276[255]!).singletonWord<(rawFrame00Block0277[0]!).singletonWord
            have hs : rawFrame00Block0276.size=256 := beq_iff_eq.mp rawFrame00Block0276_size_checked
            have hh := of_decide_eq_true rawFrame00Block0277_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0277[255]!).singletonWord<(rawFrame00Block0278[0]!).singletonWord
            have hs : rawFrame00Block0277.size=256 := beq_iff_eq.mp rawFrame00Block0277_size_checked
            have hh := of_decide_eq_true rawFrame00Block0278_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0278[255]!).singletonWord<(rawFrame00Block0279[0]!).singletonWord
            have hs : rawFrame00Block0278.size=256 := beq_iff_eq.mp rawFrame00Block0278_size_checked
            have hh := of_decide_eq_true rawFrame00Block0279_boundary_checked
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
            change (rawFrame00Block0279[255]!).singletonWord<(rawFrame00Block0280[0]!).singletonWord
            have hs : rawFrame00Block0279.size=256 := beq_iff_eq.mp rawFrame00Block0279_size_checked
            have hh := of_decide_eq_true rawFrame00Block0280_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0280[255]!).singletonWord<(rawFrame00Block0281[0]!).singletonWord
            have hs : rawFrame00Block0280.size=256 := beq_iff_eq.mp rawFrame00Block0280_size_checked
            have hh := of_decide_eq_true rawFrame00Block0281_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0281[255]!).singletonWord<(rawFrame00Block0282[0]!).singletonWord
            have hs : rawFrame00Block0281.size=256 := beq_iff_eq.mp rawFrame00Block0281_size_checked
            have hh := of_decide_eq_true rawFrame00Block0282_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0282[255]!).singletonWord<(rawFrame00Block0283[0]!).singletonWord
            have hs : rawFrame00Block0282.size=256 := beq_iff_eq.mp rawFrame00Block0282_size_checked
            have hh := of_decide_eq_true rawFrame00Block0283_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0283[255]!).singletonWord<(rawFrame00Block0284[0]!).singletonWord
            have hs : rawFrame00Block0283.size=256 := beq_iff_eq.mp rawFrame00Block0283_size_checked
            have hh := of_decide_eq_true rawFrame00Block0284_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0284[255]!).singletonWord<(rawFrame00Block0285[0]!).singletonWord
            have hs : rawFrame00Block0284.size=256 := beq_iff_eq.mp rawFrame00Block0284_size_checked
            have hh := of_decide_eq_true rawFrame00Block0285_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0285[255]!).singletonWord<(rawFrame00Block0286[0]!).singletonWord
            have hs : rawFrame00Block0285.size=256 := beq_iff_eq.mp rawFrame00Block0285_size_checked
            have hh := of_decide_eq_true rawFrame00Block0286_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0286[255]!).singletonWord<(rawFrame00Block0287[0]!).singletonWord
            have hs : rawFrame00Block0286.size=256 := beq_iff_eq.mp rawFrame00Block0286_size_checked
            have hh := of_decide_eq_true rawFrame00Block0287_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00008_checked
#print axioms RawPart00008_size
#print axioms RawPart00008_boundary

end TanukiP62.RawSyndromeCover.CertificateData
