import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00007Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part007Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part006Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00007_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00007Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0224=true
              exact rawFrame00Block0224_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0225=true
              exact rawFrame00Block0225_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0226=true
              exact rawFrame00Block0226_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0227=true
              exact rawFrame00Block0227_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0228=true
              exact rawFrame00Block0228_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0229=true
              exact rawFrame00Block0229_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0230=true
              exact rawFrame00Block0230_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0231=true
              exact rawFrame00Block0231_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0232=true
              exact rawFrame00Block0232_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0233=true
              exact rawFrame00Block0233_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0234=true
              exact rawFrame00Block0234_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0235=true
              exact rawFrame00Block0235_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0236=true
              exact rawFrame00Block0236_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0237=true
              exact rawFrame00Block0237_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0238=true
              exact rawFrame00Block0238_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0239=true
              exact rawFrame00Block0239_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0240=true
              exact rawFrame00Block0240_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0241=true
              exact rawFrame00Block0241_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0242=true
              exact rawFrame00Block0242_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0243=true
              exact rawFrame00Block0243_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0244=true
              exact rawFrame00Block0244_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0245=true
              exact rawFrame00Block0245_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0246=true
              exact rawFrame00Block0246_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0247=true
              exact rawFrame00Block0247_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0248=true
              exact rawFrame00Block0248_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0249=true
              exact rawFrame00Block0249_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0250=true
              exact rawFrame00Block0250_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0251=true
              exact rawFrame00Block0251_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0252=true
              exact rawFrame00Block0252_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0253=true
              exact rawFrame00Block0253_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0254=true
              exact rawFrame00Block0254_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0255=true
              exact rawFrame00Block0255_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00007Lookup b)=true
    rw [show rawPart00007Lookup b=#[] by simp only [rawPart00007Lookup,if_neg hc]]
    rfl

theorem RawPart00007_size (b : Nat) (hb : b<32) : (rawPart00007Lookup b).size=min 256 (1562275-256*(224+b)) := by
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
              change rawFrame00Block0224.size=min 256 (1562275-256*(224+0))
              have he : min 256 (1562275-256*(224+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0224_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0225.size=min 256 (1562275-256*(224+1))
              have he : min 256 (1562275-256*(224+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0225_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0226.size=min 256 (1562275-256*(224+2))
              have he : min 256 (1562275-256*(224+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0226_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0227.size=min 256 (1562275-256*(224+3))
              have he : min 256 (1562275-256*(224+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0227_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0228.size=min 256 (1562275-256*(224+4))
              have he : min 256 (1562275-256*(224+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0228_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0229.size=min 256 (1562275-256*(224+5))
              have he : min 256 (1562275-256*(224+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0229_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0230.size=min 256 (1562275-256*(224+6))
              have he : min 256 (1562275-256*(224+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0230_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0231.size=min 256 (1562275-256*(224+7))
              have he : min 256 (1562275-256*(224+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0231_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0232.size=min 256 (1562275-256*(224+8))
              have he : min 256 (1562275-256*(224+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0232_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0233.size=min 256 (1562275-256*(224+9))
              have he : min 256 (1562275-256*(224+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0233_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0234.size=min 256 (1562275-256*(224+10))
              have he : min 256 (1562275-256*(224+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0234_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0235.size=min 256 (1562275-256*(224+11))
              have he : min 256 (1562275-256*(224+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0235_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0236.size=min 256 (1562275-256*(224+12))
              have he : min 256 (1562275-256*(224+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0236_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0237.size=min 256 (1562275-256*(224+13))
              have he : min 256 (1562275-256*(224+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0237_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0238.size=min 256 (1562275-256*(224+14))
              have he : min 256 (1562275-256*(224+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0238_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0239.size=min 256 (1562275-256*(224+15))
              have he : min 256 (1562275-256*(224+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0239_size_checked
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
              change rawFrame00Block0240.size=min 256 (1562275-256*(224+16))
              have he : min 256 (1562275-256*(224+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0240_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0241.size=min 256 (1562275-256*(224+17))
              have he : min 256 (1562275-256*(224+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0241_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0242.size=min 256 (1562275-256*(224+18))
              have he : min 256 (1562275-256*(224+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0242_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0243.size=min 256 (1562275-256*(224+19))
              have he : min 256 (1562275-256*(224+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0243_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0244.size=min 256 (1562275-256*(224+20))
              have he : min 256 (1562275-256*(224+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0244_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0245.size=min 256 (1562275-256*(224+21))
              have he : min 256 (1562275-256*(224+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0245_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0246.size=min 256 (1562275-256*(224+22))
              have he : min 256 (1562275-256*(224+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0246_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0247.size=min 256 (1562275-256*(224+23))
              have he : min 256 (1562275-256*(224+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0247_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0248.size=min 256 (1562275-256*(224+24))
              have he : min 256 (1562275-256*(224+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0248_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0249.size=min 256 (1562275-256*(224+25))
              have he : min 256 (1562275-256*(224+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0249_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0250.size=min 256 (1562275-256*(224+26))
              have he : min 256 (1562275-256*(224+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0250_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0251.size=min 256 (1562275-256*(224+27))
              have he : min 256 (1562275-256*(224+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0251_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0252.size=min 256 (1562275-256*(224+28))
              have he : min 256 (1562275-256*(224+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0252_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0253.size=min 256 (1562275-256*(224+29))
              have he : min 256 (1562275-256*(224+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0253_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0254.size=min 256 (1562275-256*(224+30))
              have he : min 256 (1562275-256*(224+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0254_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0255.size=min 256 (1562275-256*(224+31))
              have he : min 256 (1562275-256*(224+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0255_size_checked
  ·
    have he : 1562275≤256*(224+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00007Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00007_boundary (b : Nat) (hb : b<32) (hpos : 0<224+b) (hactive : 256*(224+b)<1562275) :
    ((if b=0 then rawPart00007Previous else rawPart00007Lookup (b-1))[255]!).singletonWord <
      ((rawPart00007Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0223[255]!).singletonWord<(rawFrame00Block0224[0]!).singletonWord
            have hs : rawFrame00Block0223.size=256 := beq_iff_eq.mp rawFrame00Block0223_size_checked
            have hh := of_decide_eq_true rawFrame00Block0224_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0224[255]!).singletonWord<(rawFrame00Block0225[0]!).singletonWord
            have hs : rawFrame00Block0224.size=256 := beq_iff_eq.mp rawFrame00Block0224_size_checked
            have hh := of_decide_eq_true rawFrame00Block0225_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0225[255]!).singletonWord<(rawFrame00Block0226[0]!).singletonWord
            have hs : rawFrame00Block0225.size=256 := beq_iff_eq.mp rawFrame00Block0225_size_checked
            have hh := of_decide_eq_true rawFrame00Block0226_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0226[255]!).singletonWord<(rawFrame00Block0227[0]!).singletonWord
            have hs : rawFrame00Block0226.size=256 := beq_iff_eq.mp rawFrame00Block0226_size_checked
            have hh := of_decide_eq_true rawFrame00Block0227_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0227[255]!).singletonWord<(rawFrame00Block0228[0]!).singletonWord
            have hs : rawFrame00Block0227.size=256 := beq_iff_eq.mp rawFrame00Block0227_size_checked
            have hh := of_decide_eq_true rawFrame00Block0228_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0228[255]!).singletonWord<(rawFrame00Block0229[0]!).singletonWord
            have hs : rawFrame00Block0228.size=256 := beq_iff_eq.mp rawFrame00Block0228_size_checked
            have hh := of_decide_eq_true rawFrame00Block0229_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0229[255]!).singletonWord<(rawFrame00Block0230[0]!).singletonWord
            have hs : rawFrame00Block0229.size=256 := beq_iff_eq.mp rawFrame00Block0229_size_checked
            have hh := of_decide_eq_true rawFrame00Block0230_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0230[255]!).singletonWord<(rawFrame00Block0231[0]!).singletonWord
            have hs : rawFrame00Block0230.size=256 := beq_iff_eq.mp rawFrame00Block0230_size_checked
            have hh := of_decide_eq_true rawFrame00Block0231_boundary_checked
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
            change (rawFrame00Block0231[255]!).singletonWord<(rawFrame00Block0232[0]!).singletonWord
            have hs : rawFrame00Block0231.size=256 := beq_iff_eq.mp rawFrame00Block0231_size_checked
            have hh := of_decide_eq_true rawFrame00Block0232_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0232[255]!).singletonWord<(rawFrame00Block0233[0]!).singletonWord
            have hs : rawFrame00Block0232.size=256 := beq_iff_eq.mp rawFrame00Block0232_size_checked
            have hh := of_decide_eq_true rawFrame00Block0233_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0233[255]!).singletonWord<(rawFrame00Block0234[0]!).singletonWord
            have hs : rawFrame00Block0233.size=256 := beq_iff_eq.mp rawFrame00Block0233_size_checked
            have hh := of_decide_eq_true rawFrame00Block0234_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0234[255]!).singletonWord<(rawFrame00Block0235[0]!).singletonWord
            have hs : rawFrame00Block0234.size=256 := beq_iff_eq.mp rawFrame00Block0234_size_checked
            have hh := of_decide_eq_true rawFrame00Block0235_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0235[255]!).singletonWord<(rawFrame00Block0236[0]!).singletonWord
            have hs : rawFrame00Block0235.size=256 := beq_iff_eq.mp rawFrame00Block0235_size_checked
            have hh := of_decide_eq_true rawFrame00Block0236_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0236[255]!).singletonWord<(rawFrame00Block0237[0]!).singletonWord
            have hs : rawFrame00Block0236.size=256 := beq_iff_eq.mp rawFrame00Block0236_size_checked
            have hh := of_decide_eq_true rawFrame00Block0237_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0237[255]!).singletonWord<(rawFrame00Block0238[0]!).singletonWord
            have hs : rawFrame00Block0237.size=256 := beq_iff_eq.mp rawFrame00Block0237_size_checked
            have hh := of_decide_eq_true rawFrame00Block0238_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0238[255]!).singletonWord<(rawFrame00Block0239[0]!).singletonWord
            have hs : rawFrame00Block0238.size=256 := beq_iff_eq.mp rawFrame00Block0238_size_checked
            have hh := of_decide_eq_true rawFrame00Block0239_boundary_checked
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
            change (rawFrame00Block0239[255]!).singletonWord<(rawFrame00Block0240[0]!).singletonWord
            have hs : rawFrame00Block0239.size=256 := beq_iff_eq.mp rawFrame00Block0239_size_checked
            have hh := of_decide_eq_true rawFrame00Block0240_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0240[255]!).singletonWord<(rawFrame00Block0241[0]!).singletonWord
            have hs : rawFrame00Block0240.size=256 := beq_iff_eq.mp rawFrame00Block0240_size_checked
            have hh := of_decide_eq_true rawFrame00Block0241_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0241[255]!).singletonWord<(rawFrame00Block0242[0]!).singletonWord
            have hs : rawFrame00Block0241.size=256 := beq_iff_eq.mp rawFrame00Block0241_size_checked
            have hh := of_decide_eq_true rawFrame00Block0242_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0242[255]!).singletonWord<(rawFrame00Block0243[0]!).singletonWord
            have hs : rawFrame00Block0242.size=256 := beq_iff_eq.mp rawFrame00Block0242_size_checked
            have hh := of_decide_eq_true rawFrame00Block0243_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0243[255]!).singletonWord<(rawFrame00Block0244[0]!).singletonWord
            have hs : rawFrame00Block0243.size=256 := beq_iff_eq.mp rawFrame00Block0243_size_checked
            have hh := of_decide_eq_true rawFrame00Block0244_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0244[255]!).singletonWord<(rawFrame00Block0245[0]!).singletonWord
            have hs : rawFrame00Block0244.size=256 := beq_iff_eq.mp rawFrame00Block0244_size_checked
            have hh := of_decide_eq_true rawFrame00Block0245_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0245[255]!).singletonWord<(rawFrame00Block0246[0]!).singletonWord
            have hs : rawFrame00Block0245.size=256 := beq_iff_eq.mp rawFrame00Block0245_size_checked
            have hh := of_decide_eq_true rawFrame00Block0246_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0246[255]!).singletonWord<(rawFrame00Block0247[0]!).singletonWord
            have hs : rawFrame00Block0246.size=256 := beq_iff_eq.mp rawFrame00Block0246_size_checked
            have hh := of_decide_eq_true rawFrame00Block0247_boundary_checked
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
            change (rawFrame00Block0247[255]!).singletonWord<(rawFrame00Block0248[0]!).singletonWord
            have hs : rawFrame00Block0247.size=256 := beq_iff_eq.mp rawFrame00Block0247_size_checked
            have hh := of_decide_eq_true rawFrame00Block0248_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0248[255]!).singletonWord<(rawFrame00Block0249[0]!).singletonWord
            have hs : rawFrame00Block0248.size=256 := beq_iff_eq.mp rawFrame00Block0248_size_checked
            have hh := of_decide_eq_true rawFrame00Block0249_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0249[255]!).singletonWord<(rawFrame00Block0250[0]!).singletonWord
            have hs : rawFrame00Block0249.size=256 := beq_iff_eq.mp rawFrame00Block0249_size_checked
            have hh := of_decide_eq_true rawFrame00Block0250_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0250[255]!).singletonWord<(rawFrame00Block0251[0]!).singletonWord
            have hs : rawFrame00Block0250.size=256 := beq_iff_eq.mp rawFrame00Block0250_size_checked
            have hh := of_decide_eq_true rawFrame00Block0251_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0251[255]!).singletonWord<(rawFrame00Block0252[0]!).singletonWord
            have hs : rawFrame00Block0251.size=256 := beq_iff_eq.mp rawFrame00Block0251_size_checked
            have hh := of_decide_eq_true rawFrame00Block0252_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0252[255]!).singletonWord<(rawFrame00Block0253[0]!).singletonWord
            have hs : rawFrame00Block0252.size=256 := beq_iff_eq.mp rawFrame00Block0252_size_checked
            have hh := of_decide_eq_true rawFrame00Block0253_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0253[255]!).singletonWord<(rawFrame00Block0254[0]!).singletonWord
            have hs : rawFrame00Block0253.size=256 := beq_iff_eq.mp rawFrame00Block0253_size_checked
            have hh := of_decide_eq_true rawFrame00Block0254_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0254[255]!).singletonWord<(rawFrame00Block0255[0]!).singletonWord
            have hs : rawFrame00Block0254.size=256 := beq_iff_eq.mp rawFrame00Block0254_size_checked
            have hh := of_decide_eq_true rawFrame00Block0255_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00007_checked
#print axioms RawPart00007_size
#print axioms RawPart00007_boundary

end TanukiP62.RawSyndromeCover.CertificateData
