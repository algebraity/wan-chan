import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00100Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part100Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part099Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00100_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00100Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3200=true
              exact rawFrame00Block3200_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3201=true
              exact rawFrame00Block3201_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3202=true
              exact rawFrame00Block3202_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3203=true
              exact rawFrame00Block3203_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3204=true
              exact rawFrame00Block3204_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3205=true
              exact rawFrame00Block3205_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3206=true
              exact rawFrame00Block3206_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3207=true
              exact rawFrame00Block3207_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3208=true
              exact rawFrame00Block3208_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3209=true
              exact rawFrame00Block3209_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3210=true
              exact rawFrame00Block3210_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3211=true
              exact rawFrame00Block3211_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3212=true
              exact rawFrame00Block3212_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3213=true
              exact rawFrame00Block3213_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3214=true
              exact rawFrame00Block3214_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3215=true
              exact rawFrame00Block3215_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3216=true
              exact rawFrame00Block3216_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3217=true
              exact rawFrame00Block3217_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3218=true
              exact rawFrame00Block3218_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3219=true
              exact rawFrame00Block3219_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3220=true
              exact rawFrame00Block3220_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3221=true
              exact rawFrame00Block3221_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3222=true
              exact rawFrame00Block3222_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3223=true
              exact rawFrame00Block3223_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3224=true
              exact rawFrame00Block3224_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3225=true
              exact rawFrame00Block3225_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3226=true
              exact rawFrame00Block3226_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3227=true
              exact rawFrame00Block3227_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3228=true
              exact rawFrame00Block3228_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3229=true
              exact rawFrame00Block3229_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3230=true
              exact rawFrame00Block3230_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3231=true
              exact rawFrame00Block3231_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00100Lookup b)=true
    rw [show rawPart00100Lookup b=#[] by simp only [rawPart00100Lookup,if_neg hc]]
    rfl

theorem RawPart00100_size (b : Nat) (hb : b<32) : (rawPart00100Lookup b).size=min 256 (1562275-256*(3200+b)) := by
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
              change rawFrame00Block3200.size=min 256 (1562275-256*(3200+0))
              have he : min 256 (1562275-256*(3200+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3200_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3201.size=min 256 (1562275-256*(3200+1))
              have he : min 256 (1562275-256*(3200+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3201_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3202.size=min 256 (1562275-256*(3200+2))
              have he : min 256 (1562275-256*(3200+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3202_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3203.size=min 256 (1562275-256*(3200+3))
              have he : min 256 (1562275-256*(3200+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3203_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3204.size=min 256 (1562275-256*(3200+4))
              have he : min 256 (1562275-256*(3200+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3204_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3205.size=min 256 (1562275-256*(3200+5))
              have he : min 256 (1562275-256*(3200+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3205_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3206.size=min 256 (1562275-256*(3200+6))
              have he : min 256 (1562275-256*(3200+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3206_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3207.size=min 256 (1562275-256*(3200+7))
              have he : min 256 (1562275-256*(3200+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3207_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3208.size=min 256 (1562275-256*(3200+8))
              have he : min 256 (1562275-256*(3200+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3208_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3209.size=min 256 (1562275-256*(3200+9))
              have he : min 256 (1562275-256*(3200+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3209_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3210.size=min 256 (1562275-256*(3200+10))
              have he : min 256 (1562275-256*(3200+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3210_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3211.size=min 256 (1562275-256*(3200+11))
              have he : min 256 (1562275-256*(3200+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3211_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3212.size=min 256 (1562275-256*(3200+12))
              have he : min 256 (1562275-256*(3200+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3212_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3213.size=min 256 (1562275-256*(3200+13))
              have he : min 256 (1562275-256*(3200+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3213_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3214.size=min 256 (1562275-256*(3200+14))
              have he : min 256 (1562275-256*(3200+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3214_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3215.size=min 256 (1562275-256*(3200+15))
              have he : min 256 (1562275-256*(3200+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3215_size_checked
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
              change rawFrame00Block3216.size=min 256 (1562275-256*(3200+16))
              have he : min 256 (1562275-256*(3200+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3216_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3217.size=min 256 (1562275-256*(3200+17))
              have he : min 256 (1562275-256*(3200+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3217_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3218.size=min 256 (1562275-256*(3200+18))
              have he : min 256 (1562275-256*(3200+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3218_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3219.size=min 256 (1562275-256*(3200+19))
              have he : min 256 (1562275-256*(3200+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3219_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3220.size=min 256 (1562275-256*(3200+20))
              have he : min 256 (1562275-256*(3200+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3220_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3221.size=min 256 (1562275-256*(3200+21))
              have he : min 256 (1562275-256*(3200+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3221_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3222.size=min 256 (1562275-256*(3200+22))
              have he : min 256 (1562275-256*(3200+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3222_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3223.size=min 256 (1562275-256*(3200+23))
              have he : min 256 (1562275-256*(3200+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3223_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3224.size=min 256 (1562275-256*(3200+24))
              have he : min 256 (1562275-256*(3200+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3224_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3225.size=min 256 (1562275-256*(3200+25))
              have he : min 256 (1562275-256*(3200+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3225_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3226.size=min 256 (1562275-256*(3200+26))
              have he : min 256 (1562275-256*(3200+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3226_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3227.size=min 256 (1562275-256*(3200+27))
              have he : min 256 (1562275-256*(3200+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3227_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3228.size=min 256 (1562275-256*(3200+28))
              have he : min 256 (1562275-256*(3200+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3228_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3229.size=min 256 (1562275-256*(3200+29))
              have he : min 256 (1562275-256*(3200+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3229_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3230.size=min 256 (1562275-256*(3200+30))
              have he : min 256 (1562275-256*(3200+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3230_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3231.size=min 256 (1562275-256*(3200+31))
              have he : min 256 (1562275-256*(3200+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3231_size_checked
  ·
    have he : 1562275≤256*(3200+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00100Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00100_boundary (b : Nat) (hb : b<32) (hpos : 0<3200+b) (hactive : 256*(3200+b)<1562275) :
    ((if b=0 then rawPart00100Previous else rawPart00100Lookup (b-1))[255]!).singletonWord <
      ((rawPart00100Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3199[255]!).singletonWord<(rawFrame00Block3200[0]!).singletonWord
            have hs : rawFrame00Block3199.size=256 := beq_iff_eq.mp rawFrame00Block3199_size_checked
            have hh := of_decide_eq_true rawFrame00Block3200_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3200[255]!).singletonWord<(rawFrame00Block3201[0]!).singletonWord
            have hs : rawFrame00Block3200.size=256 := beq_iff_eq.mp rawFrame00Block3200_size_checked
            have hh := of_decide_eq_true rawFrame00Block3201_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3201[255]!).singletonWord<(rawFrame00Block3202[0]!).singletonWord
            have hs : rawFrame00Block3201.size=256 := beq_iff_eq.mp rawFrame00Block3201_size_checked
            have hh := of_decide_eq_true rawFrame00Block3202_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3202[255]!).singletonWord<(rawFrame00Block3203[0]!).singletonWord
            have hs : rawFrame00Block3202.size=256 := beq_iff_eq.mp rawFrame00Block3202_size_checked
            have hh := of_decide_eq_true rawFrame00Block3203_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3203[255]!).singletonWord<(rawFrame00Block3204[0]!).singletonWord
            have hs : rawFrame00Block3203.size=256 := beq_iff_eq.mp rawFrame00Block3203_size_checked
            have hh := of_decide_eq_true rawFrame00Block3204_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3204[255]!).singletonWord<(rawFrame00Block3205[0]!).singletonWord
            have hs : rawFrame00Block3204.size=256 := beq_iff_eq.mp rawFrame00Block3204_size_checked
            have hh := of_decide_eq_true rawFrame00Block3205_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3205[255]!).singletonWord<(rawFrame00Block3206[0]!).singletonWord
            have hs : rawFrame00Block3205.size=256 := beq_iff_eq.mp rawFrame00Block3205_size_checked
            have hh := of_decide_eq_true rawFrame00Block3206_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3206[255]!).singletonWord<(rawFrame00Block3207[0]!).singletonWord
            have hs : rawFrame00Block3206.size=256 := beq_iff_eq.mp rawFrame00Block3206_size_checked
            have hh := of_decide_eq_true rawFrame00Block3207_boundary_checked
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
            change (rawFrame00Block3207[255]!).singletonWord<(rawFrame00Block3208[0]!).singletonWord
            have hs : rawFrame00Block3207.size=256 := beq_iff_eq.mp rawFrame00Block3207_size_checked
            have hh := of_decide_eq_true rawFrame00Block3208_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3208[255]!).singletonWord<(rawFrame00Block3209[0]!).singletonWord
            have hs : rawFrame00Block3208.size=256 := beq_iff_eq.mp rawFrame00Block3208_size_checked
            have hh := of_decide_eq_true rawFrame00Block3209_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3209[255]!).singletonWord<(rawFrame00Block3210[0]!).singletonWord
            have hs : rawFrame00Block3209.size=256 := beq_iff_eq.mp rawFrame00Block3209_size_checked
            have hh := of_decide_eq_true rawFrame00Block3210_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3210[255]!).singletonWord<(rawFrame00Block3211[0]!).singletonWord
            have hs : rawFrame00Block3210.size=256 := beq_iff_eq.mp rawFrame00Block3210_size_checked
            have hh := of_decide_eq_true rawFrame00Block3211_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3211[255]!).singletonWord<(rawFrame00Block3212[0]!).singletonWord
            have hs : rawFrame00Block3211.size=256 := beq_iff_eq.mp rawFrame00Block3211_size_checked
            have hh := of_decide_eq_true rawFrame00Block3212_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3212[255]!).singletonWord<(rawFrame00Block3213[0]!).singletonWord
            have hs : rawFrame00Block3212.size=256 := beq_iff_eq.mp rawFrame00Block3212_size_checked
            have hh := of_decide_eq_true rawFrame00Block3213_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3213[255]!).singletonWord<(rawFrame00Block3214[0]!).singletonWord
            have hs : rawFrame00Block3213.size=256 := beq_iff_eq.mp rawFrame00Block3213_size_checked
            have hh := of_decide_eq_true rawFrame00Block3214_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3214[255]!).singletonWord<(rawFrame00Block3215[0]!).singletonWord
            have hs : rawFrame00Block3214.size=256 := beq_iff_eq.mp rawFrame00Block3214_size_checked
            have hh := of_decide_eq_true rawFrame00Block3215_boundary_checked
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
            change (rawFrame00Block3215[255]!).singletonWord<(rawFrame00Block3216[0]!).singletonWord
            have hs : rawFrame00Block3215.size=256 := beq_iff_eq.mp rawFrame00Block3215_size_checked
            have hh := of_decide_eq_true rawFrame00Block3216_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3216[255]!).singletonWord<(rawFrame00Block3217[0]!).singletonWord
            have hs : rawFrame00Block3216.size=256 := beq_iff_eq.mp rawFrame00Block3216_size_checked
            have hh := of_decide_eq_true rawFrame00Block3217_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3217[255]!).singletonWord<(rawFrame00Block3218[0]!).singletonWord
            have hs : rawFrame00Block3217.size=256 := beq_iff_eq.mp rawFrame00Block3217_size_checked
            have hh := of_decide_eq_true rawFrame00Block3218_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3218[255]!).singletonWord<(rawFrame00Block3219[0]!).singletonWord
            have hs : rawFrame00Block3218.size=256 := beq_iff_eq.mp rawFrame00Block3218_size_checked
            have hh := of_decide_eq_true rawFrame00Block3219_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3219[255]!).singletonWord<(rawFrame00Block3220[0]!).singletonWord
            have hs : rawFrame00Block3219.size=256 := beq_iff_eq.mp rawFrame00Block3219_size_checked
            have hh := of_decide_eq_true rawFrame00Block3220_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3220[255]!).singletonWord<(rawFrame00Block3221[0]!).singletonWord
            have hs : rawFrame00Block3220.size=256 := beq_iff_eq.mp rawFrame00Block3220_size_checked
            have hh := of_decide_eq_true rawFrame00Block3221_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3221[255]!).singletonWord<(rawFrame00Block3222[0]!).singletonWord
            have hs : rawFrame00Block3221.size=256 := beq_iff_eq.mp rawFrame00Block3221_size_checked
            have hh := of_decide_eq_true rawFrame00Block3222_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3222[255]!).singletonWord<(rawFrame00Block3223[0]!).singletonWord
            have hs : rawFrame00Block3222.size=256 := beq_iff_eq.mp rawFrame00Block3222_size_checked
            have hh := of_decide_eq_true rawFrame00Block3223_boundary_checked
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
            change (rawFrame00Block3223[255]!).singletonWord<(rawFrame00Block3224[0]!).singletonWord
            have hs : rawFrame00Block3223.size=256 := beq_iff_eq.mp rawFrame00Block3223_size_checked
            have hh := of_decide_eq_true rawFrame00Block3224_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3224[255]!).singletonWord<(rawFrame00Block3225[0]!).singletonWord
            have hs : rawFrame00Block3224.size=256 := beq_iff_eq.mp rawFrame00Block3224_size_checked
            have hh := of_decide_eq_true rawFrame00Block3225_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3225[255]!).singletonWord<(rawFrame00Block3226[0]!).singletonWord
            have hs : rawFrame00Block3225.size=256 := beq_iff_eq.mp rawFrame00Block3225_size_checked
            have hh := of_decide_eq_true rawFrame00Block3226_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3226[255]!).singletonWord<(rawFrame00Block3227[0]!).singletonWord
            have hs : rawFrame00Block3226.size=256 := beq_iff_eq.mp rawFrame00Block3226_size_checked
            have hh := of_decide_eq_true rawFrame00Block3227_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3227[255]!).singletonWord<(rawFrame00Block3228[0]!).singletonWord
            have hs : rawFrame00Block3227.size=256 := beq_iff_eq.mp rawFrame00Block3227_size_checked
            have hh := of_decide_eq_true rawFrame00Block3228_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3228[255]!).singletonWord<(rawFrame00Block3229[0]!).singletonWord
            have hs : rawFrame00Block3228.size=256 := beq_iff_eq.mp rawFrame00Block3228_size_checked
            have hh := of_decide_eq_true rawFrame00Block3229_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3229[255]!).singletonWord<(rawFrame00Block3230[0]!).singletonWord
            have hs : rawFrame00Block3229.size=256 := beq_iff_eq.mp rawFrame00Block3229_size_checked
            have hh := of_decide_eq_true rawFrame00Block3230_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3230[255]!).singletonWord<(rawFrame00Block3231[0]!).singletonWord
            have hs : rawFrame00Block3230.size=256 := beq_iff_eq.mp rawFrame00Block3230_size_checked
            have hh := of_decide_eq_true rawFrame00Block3231_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00100_checked
#print axioms RawPart00100_size
#print axioms RawPart00100_boundary

end TanukiP62.RawSyndromeCover.CertificateData
