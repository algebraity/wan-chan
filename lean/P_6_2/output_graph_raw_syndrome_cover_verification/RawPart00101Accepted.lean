import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00101Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part101Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part100Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00101_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00101Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3232=true
              exact rawFrame00Block3232_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3233=true
              exact rawFrame00Block3233_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3234=true
              exact rawFrame00Block3234_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3235=true
              exact rawFrame00Block3235_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3236=true
              exact rawFrame00Block3236_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3237=true
              exact rawFrame00Block3237_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3238=true
              exact rawFrame00Block3238_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3239=true
              exact rawFrame00Block3239_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3240=true
              exact rawFrame00Block3240_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3241=true
              exact rawFrame00Block3241_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3242=true
              exact rawFrame00Block3242_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3243=true
              exact rawFrame00Block3243_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3244=true
              exact rawFrame00Block3244_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3245=true
              exact rawFrame00Block3245_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3246=true
              exact rawFrame00Block3246_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3247=true
              exact rawFrame00Block3247_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3248=true
              exact rawFrame00Block3248_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3249=true
              exact rawFrame00Block3249_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3250=true
              exact rawFrame00Block3250_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3251=true
              exact rawFrame00Block3251_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3252=true
              exact rawFrame00Block3252_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3253=true
              exact rawFrame00Block3253_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3254=true
              exact rawFrame00Block3254_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3255=true
              exact rawFrame00Block3255_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3256=true
              exact rawFrame00Block3256_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3257=true
              exact rawFrame00Block3257_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3258=true
              exact rawFrame00Block3258_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3259=true
              exact rawFrame00Block3259_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3260=true
              exact rawFrame00Block3260_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3261=true
              exact rawFrame00Block3261_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3262=true
              exact rawFrame00Block3262_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3263=true
              exact rawFrame00Block3263_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00101Lookup b)=true
    rw [show rawPart00101Lookup b=#[] by simp only [rawPart00101Lookup,if_neg hc]]
    rfl

theorem RawPart00101_size (b : Nat) (hb : b<32) : (rawPart00101Lookup b).size=min 256 (1562275-256*(3232+b)) := by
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
              change rawFrame00Block3232.size=min 256 (1562275-256*(3232+0))
              have he : min 256 (1562275-256*(3232+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3232_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3233.size=min 256 (1562275-256*(3232+1))
              have he : min 256 (1562275-256*(3232+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3233_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3234.size=min 256 (1562275-256*(3232+2))
              have he : min 256 (1562275-256*(3232+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3234_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3235.size=min 256 (1562275-256*(3232+3))
              have he : min 256 (1562275-256*(3232+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3235_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3236.size=min 256 (1562275-256*(3232+4))
              have he : min 256 (1562275-256*(3232+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3236_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3237.size=min 256 (1562275-256*(3232+5))
              have he : min 256 (1562275-256*(3232+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3237_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3238.size=min 256 (1562275-256*(3232+6))
              have he : min 256 (1562275-256*(3232+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3238_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3239.size=min 256 (1562275-256*(3232+7))
              have he : min 256 (1562275-256*(3232+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3239_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3240.size=min 256 (1562275-256*(3232+8))
              have he : min 256 (1562275-256*(3232+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3240_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3241.size=min 256 (1562275-256*(3232+9))
              have he : min 256 (1562275-256*(3232+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3241_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3242.size=min 256 (1562275-256*(3232+10))
              have he : min 256 (1562275-256*(3232+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3242_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3243.size=min 256 (1562275-256*(3232+11))
              have he : min 256 (1562275-256*(3232+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3243_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3244.size=min 256 (1562275-256*(3232+12))
              have he : min 256 (1562275-256*(3232+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3244_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3245.size=min 256 (1562275-256*(3232+13))
              have he : min 256 (1562275-256*(3232+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3245_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3246.size=min 256 (1562275-256*(3232+14))
              have he : min 256 (1562275-256*(3232+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3246_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3247.size=min 256 (1562275-256*(3232+15))
              have he : min 256 (1562275-256*(3232+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3247_size_checked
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
              change rawFrame00Block3248.size=min 256 (1562275-256*(3232+16))
              have he : min 256 (1562275-256*(3232+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3248_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3249.size=min 256 (1562275-256*(3232+17))
              have he : min 256 (1562275-256*(3232+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3249_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3250.size=min 256 (1562275-256*(3232+18))
              have he : min 256 (1562275-256*(3232+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3250_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3251.size=min 256 (1562275-256*(3232+19))
              have he : min 256 (1562275-256*(3232+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3251_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3252.size=min 256 (1562275-256*(3232+20))
              have he : min 256 (1562275-256*(3232+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3252_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3253.size=min 256 (1562275-256*(3232+21))
              have he : min 256 (1562275-256*(3232+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3253_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3254.size=min 256 (1562275-256*(3232+22))
              have he : min 256 (1562275-256*(3232+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3254_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3255.size=min 256 (1562275-256*(3232+23))
              have he : min 256 (1562275-256*(3232+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3255_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3256.size=min 256 (1562275-256*(3232+24))
              have he : min 256 (1562275-256*(3232+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3256_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3257.size=min 256 (1562275-256*(3232+25))
              have he : min 256 (1562275-256*(3232+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3257_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3258.size=min 256 (1562275-256*(3232+26))
              have he : min 256 (1562275-256*(3232+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3258_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3259.size=min 256 (1562275-256*(3232+27))
              have he : min 256 (1562275-256*(3232+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3259_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3260.size=min 256 (1562275-256*(3232+28))
              have he : min 256 (1562275-256*(3232+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3260_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3261.size=min 256 (1562275-256*(3232+29))
              have he : min 256 (1562275-256*(3232+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3261_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3262.size=min 256 (1562275-256*(3232+30))
              have he : min 256 (1562275-256*(3232+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3262_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3263.size=min 256 (1562275-256*(3232+31))
              have he : min 256 (1562275-256*(3232+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3263_size_checked
  ·
    have he : 1562275≤256*(3232+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00101Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00101_boundary (b : Nat) (hb : b<32) (hpos : 0<3232+b) (hactive : 256*(3232+b)<1562275) :
    ((if b=0 then rawPart00101Previous else rawPart00101Lookup (b-1))[255]!).singletonWord <
      ((rawPart00101Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3231[255]!).singletonWord<(rawFrame00Block3232[0]!).singletonWord
            have hs : rawFrame00Block3231.size=256 := beq_iff_eq.mp rawFrame00Block3231_size_checked
            have hh := of_decide_eq_true rawFrame00Block3232_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3232[255]!).singletonWord<(rawFrame00Block3233[0]!).singletonWord
            have hs : rawFrame00Block3232.size=256 := beq_iff_eq.mp rawFrame00Block3232_size_checked
            have hh := of_decide_eq_true rawFrame00Block3233_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3233[255]!).singletonWord<(rawFrame00Block3234[0]!).singletonWord
            have hs : rawFrame00Block3233.size=256 := beq_iff_eq.mp rawFrame00Block3233_size_checked
            have hh := of_decide_eq_true rawFrame00Block3234_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3234[255]!).singletonWord<(rawFrame00Block3235[0]!).singletonWord
            have hs : rawFrame00Block3234.size=256 := beq_iff_eq.mp rawFrame00Block3234_size_checked
            have hh := of_decide_eq_true rawFrame00Block3235_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3235[255]!).singletonWord<(rawFrame00Block3236[0]!).singletonWord
            have hs : rawFrame00Block3235.size=256 := beq_iff_eq.mp rawFrame00Block3235_size_checked
            have hh := of_decide_eq_true rawFrame00Block3236_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3236[255]!).singletonWord<(rawFrame00Block3237[0]!).singletonWord
            have hs : rawFrame00Block3236.size=256 := beq_iff_eq.mp rawFrame00Block3236_size_checked
            have hh := of_decide_eq_true rawFrame00Block3237_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3237[255]!).singletonWord<(rawFrame00Block3238[0]!).singletonWord
            have hs : rawFrame00Block3237.size=256 := beq_iff_eq.mp rawFrame00Block3237_size_checked
            have hh := of_decide_eq_true rawFrame00Block3238_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3238[255]!).singletonWord<(rawFrame00Block3239[0]!).singletonWord
            have hs : rawFrame00Block3238.size=256 := beq_iff_eq.mp rawFrame00Block3238_size_checked
            have hh := of_decide_eq_true rawFrame00Block3239_boundary_checked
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
            change (rawFrame00Block3239[255]!).singletonWord<(rawFrame00Block3240[0]!).singletonWord
            have hs : rawFrame00Block3239.size=256 := beq_iff_eq.mp rawFrame00Block3239_size_checked
            have hh := of_decide_eq_true rawFrame00Block3240_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3240[255]!).singletonWord<(rawFrame00Block3241[0]!).singletonWord
            have hs : rawFrame00Block3240.size=256 := beq_iff_eq.mp rawFrame00Block3240_size_checked
            have hh := of_decide_eq_true rawFrame00Block3241_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3241[255]!).singletonWord<(rawFrame00Block3242[0]!).singletonWord
            have hs : rawFrame00Block3241.size=256 := beq_iff_eq.mp rawFrame00Block3241_size_checked
            have hh := of_decide_eq_true rawFrame00Block3242_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3242[255]!).singletonWord<(rawFrame00Block3243[0]!).singletonWord
            have hs : rawFrame00Block3242.size=256 := beq_iff_eq.mp rawFrame00Block3242_size_checked
            have hh := of_decide_eq_true rawFrame00Block3243_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3243[255]!).singletonWord<(rawFrame00Block3244[0]!).singletonWord
            have hs : rawFrame00Block3243.size=256 := beq_iff_eq.mp rawFrame00Block3243_size_checked
            have hh := of_decide_eq_true rawFrame00Block3244_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3244[255]!).singletonWord<(rawFrame00Block3245[0]!).singletonWord
            have hs : rawFrame00Block3244.size=256 := beq_iff_eq.mp rawFrame00Block3244_size_checked
            have hh := of_decide_eq_true rawFrame00Block3245_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3245[255]!).singletonWord<(rawFrame00Block3246[0]!).singletonWord
            have hs : rawFrame00Block3245.size=256 := beq_iff_eq.mp rawFrame00Block3245_size_checked
            have hh := of_decide_eq_true rawFrame00Block3246_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3246[255]!).singletonWord<(rawFrame00Block3247[0]!).singletonWord
            have hs : rawFrame00Block3246.size=256 := beq_iff_eq.mp rawFrame00Block3246_size_checked
            have hh := of_decide_eq_true rawFrame00Block3247_boundary_checked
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
            change (rawFrame00Block3247[255]!).singletonWord<(rawFrame00Block3248[0]!).singletonWord
            have hs : rawFrame00Block3247.size=256 := beq_iff_eq.mp rawFrame00Block3247_size_checked
            have hh := of_decide_eq_true rawFrame00Block3248_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3248[255]!).singletonWord<(rawFrame00Block3249[0]!).singletonWord
            have hs : rawFrame00Block3248.size=256 := beq_iff_eq.mp rawFrame00Block3248_size_checked
            have hh := of_decide_eq_true rawFrame00Block3249_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3249[255]!).singletonWord<(rawFrame00Block3250[0]!).singletonWord
            have hs : rawFrame00Block3249.size=256 := beq_iff_eq.mp rawFrame00Block3249_size_checked
            have hh := of_decide_eq_true rawFrame00Block3250_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3250[255]!).singletonWord<(rawFrame00Block3251[0]!).singletonWord
            have hs : rawFrame00Block3250.size=256 := beq_iff_eq.mp rawFrame00Block3250_size_checked
            have hh := of_decide_eq_true rawFrame00Block3251_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3251[255]!).singletonWord<(rawFrame00Block3252[0]!).singletonWord
            have hs : rawFrame00Block3251.size=256 := beq_iff_eq.mp rawFrame00Block3251_size_checked
            have hh := of_decide_eq_true rawFrame00Block3252_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3252[255]!).singletonWord<(rawFrame00Block3253[0]!).singletonWord
            have hs : rawFrame00Block3252.size=256 := beq_iff_eq.mp rawFrame00Block3252_size_checked
            have hh := of_decide_eq_true rawFrame00Block3253_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3253[255]!).singletonWord<(rawFrame00Block3254[0]!).singletonWord
            have hs : rawFrame00Block3253.size=256 := beq_iff_eq.mp rawFrame00Block3253_size_checked
            have hh := of_decide_eq_true rawFrame00Block3254_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3254[255]!).singletonWord<(rawFrame00Block3255[0]!).singletonWord
            have hs : rawFrame00Block3254.size=256 := beq_iff_eq.mp rawFrame00Block3254_size_checked
            have hh := of_decide_eq_true rawFrame00Block3255_boundary_checked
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
            change (rawFrame00Block3255[255]!).singletonWord<(rawFrame00Block3256[0]!).singletonWord
            have hs : rawFrame00Block3255.size=256 := beq_iff_eq.mp rawFrame00Block3255_size_checked
            have hh := of_decide_eq_true rawFrame00Block3256_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3256[255]!).singletonWord<(rawFrame00Block3257[0]!).singletonWord
            have hs : rawFrame00Block3256.size=256 := beq_iff_eq.mp rawFrame00Block3256_size_checked
            have hh := of_decide_eq_true rawFrame00Block3257_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3257[255]!).singletonWord<(rawFrame00Block3258[0]!).singletonWord
            have hs : rawFrame00Block3257.size=256 := beq_iff_eq.mp rawFrame00Block3257_size_checked
            have hh := of_decide_eq_true rawFrame00Block3258_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3258[255]!).singletonWord<(rawFrame00Block3259[0]!).singletonWord
            have hs : rawFrame00Block3258.size=256 := beq_iff_eq.mp rawFrame00Block3258_size_checked
            have hh := of_decide_eq_true rawFrame00Block3259_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3259[255]!).singletonWord<(rawFrame00Block3260[0]!).singletonWord
            have hs : rawFrame00Block3259.size=256 := beq_iff_eq.mp rawFrame00Block3259_size_checked
            have hh := of_decide_eq_true rawFrame00Block3260_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3260[255]!).singletonWord<(rawFrame00Block3261[0]!).singletonWord
            have hs : rawFrame00Block3260.size=256 := beq_iff_eq.mp rawFrame00Block3260_size_checked
            have hh := of_decide_eq_true rawFrame00Block3261_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3261[255]!).singletonWord<(rawFrame00Block3262[0]!).singletonWord
            have hs : rawFrame00Block3261.size=256 := beq_iff_eq.mp rawFrame00Block3261_size_checked
            have hh := of_decide_eq_true rawFrame00Block3262_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3262[255]!).singletonWord<(rawFrame00Block3263[0]!).singletonWord
            have hs : rawFrame00Block3262.size=256 := beq_iff_eq.mp rawFrame00Block3262_size_checked
            have hh := of_decide_eq_true rawFrame00Block3263_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00101_checked
#print axioms RawPart00101_size
#print axioms RawPart00101_boundary

end TanukiP62.RawSyndromeCover.CertificateData
