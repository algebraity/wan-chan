import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00163Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part163Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part162Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00163_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00163Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5216=true
              exact rawFrame00Block5216_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5217=true
              exact rawFrame00Block5217_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5218=true
              exact rawFrame00Block5218_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5219=true
              exact rawFrame00Block5219_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5220=true
              exact rawFrame00Block5220_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5221=true
              exact rawFrame00Block5221_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5222=true
              exact rawFrame00Block5222_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5223=true
              exact rawFrame00Block5223_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5224=true
              exact rawFrame00Block5224_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5225=true
              exact rawFrame00Block5225_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5226=true
              exact rawFrame00Block5226_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5227=true
              exact rawFrame00Block5227_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5228=true
              exact rawFrame00Block5228_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5229=true
              exact rawFrame00Block5229_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5230=true
              exact rawFrame00Block5230_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5231=true
              exact rawFrame00Block5231_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5232=true
              exact rawFrame00Block5232_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5233=true
              exact rawFrame00Block5233_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5234=true
              exact rawFrame00Block5234_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5235=true
              exact rawFrame00Block5235_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5236=true
              exact rawFrame00Block5236_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5237=true
              exact rawFrame00Block5237_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5238=true
              exact rawFrame00Block5238_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5239=true
              exact rawFrame00Block5239_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5240=true
              exact rawFrame00Block5240_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5241=true
              exact rawFrame00Block5241_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5242=true
              exact rawFrame00Block5242_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5243=true
              exact rawFrame00Block5243_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5244=true
              exact rawFrame00Block5244_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5245=true
              exact rawFrame00Block5245_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5246=true
              exact rawFrame00Block5246_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5247=true
              exact rawFrame00Block5247_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00163Lookup b)=true
    rw [show rawPart00163Lookup b=#[] by simp only [rawPart00163Lookup,if_neg hc]]
    rfl

theorem RawPart00163_size (b : Nat) (hb : b<32) : (rawPart00163Lookup b).size=min 256 (1562275-256*(5216+b)) := by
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
              change rawFrame00Block5216.size=min 256 (1562275-256*(5216+0))
              have he : min 256 (1562275-256*(5216+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5216_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5217.size=min 256 (1562275-256*(5216+1))
              have he : min 256 (1562275-256*(5216+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5217_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5218.size=min 256 (1562275-256*(5216+2))
              have he : min 256 (1562275-256*(5216+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5218_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5219.size=min 256 (1562275-256*(5216+3))
              have he : min 256 (1562275-256*(5216+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5219_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5220.size=min 256 (1562275-256*(5216+4))
              have he : min 256 (1562275-256*(5216+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5220_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5221.size=min 256 (1562275-256*(5216+5))
              have he : min 256 (1562275-256*(5216+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5221_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5222.size=min 256 (1562275-256*(5216+6))
              have he : min 256 (1562275-256*(5216+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5222_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5223.size=min 256 (1562275-256*(5216+7))
              have he : min 256 (1562275-256*(5216+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5223_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5224.size=min 256 (1562275-256*(5216+8))
              have he : min 256 (1562275-256*(5216+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5224_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5225.size=min 256 (1562275-256*(5216+9))
              have he : min 256 (1562275-256*(5216+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5225_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5226.size=min 256 (1562275-256*(5216+10))
              have he : min 256 (1562275-256*(5216+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5226_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5227.size=min 256 (1562275-256*(5216+11))
              have he : min 256 (1562275-256*(5216+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5227_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5228.size=min 256 (1562275-256*(5216+12))
              have he : min 256 (1562275-256*(5216+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5228_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5229.size=min 256 (1562275-256*(5216+13))
              have he : min 256 (1562275-256*(5216+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5229_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5230.size=min 256 (1562275-256*(5216+14))
              have he : min 256 (1562275-256*(5216+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5230_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5231.size=min 256 (1562275-256*(5216+15))
              have he : min 256 (1562275-256*(5216+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5231_size_checked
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
              change rawFrame00Block5232.size=min 256 (1562275-256*(5216+16))
              have he : min 256 (1562275-256*(5216+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5232_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5233.size=min 256 (1562275-256*(5216+17))
              have he : min 256 (1562275-256*(5216+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5233_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5234.size=min 256 (1562275-256*(5216+18))
              have he : min 256 (1562275-256*(5216+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5234_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5235.size=min 256 (1562275-256*(5216+19))
              have he : min 256 (1562275-256*(5216+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5235_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5236.size=min 256 (1562275-256*(5216+20))
              have he : min 256 (1562275-256*(5216+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5236_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5237.size=min 256 (1562275-256*(5216+21))
              have he : min 256 (1562275-256*(5216+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5237_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5238.size=min 256 (1562275-256*(5216+22))
              have he : min 256 (1562275-256*(5216+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5238_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5239.size=min 256 (1562275-256*(5216+23))
              have he : min 256 (1562275-256*(5216+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5239_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5240.size=min 256 (1562275-256*(5216+24))
              have he : min 256 (1562275-256*(5216+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5240_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5241.size=min 256 (1562275-256*(5216+25))
              have he : min 256 (1562275-256*(5216+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5241_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5242.size=min 256 (1562275-256*(5216+26))
              have he : min 256 (1562275-256*(5216+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5242_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5243.size=min 256 (1562275-256*(5216+27))
              have he : min 256 (1562275-256*(5216+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5243_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5244.size=min 256 (1562275-256*(5216+28))
              have he : min 256 (1562275-256*(5216+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5244_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5245.size=min 256 (1562275-256*(5216+29))
              have he : min 256 (1562275-256*(5216+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5245_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5246.size=min 256 (1562275-256*(5216+30))
              have he : min 256 (1562275-256*(5216+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5246_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5247.size=min 256 (1562275-256*(5216+31))
              have he : min 256 (1562275-256*(5216+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5247_size_checked
  ·
    have he : 1562275≤256*(5216+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00163Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00163_boundary (b : Nat) (hb : b<32) (hpos : 0<5216+b) (hactive : 256*(5216+b)<1562275) :
    ((if b=0 then rawPart00163Previous else rawPart00163Lookup (b-1))[255]!).singletonWord <
      ((rawPart00163Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5215[255]!).singletonWord<(rawFrame00Block5216[0]!).singletonWord
            have hs : rawFrame00Block5215.size=256 := beq_iff_eq.mp rawFrame00Block5215_size_checked
            have hh := of_decide_eq_true rawFrame00Block5216_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5216[255]!).singletonWord<(rawFrame00Block5217[0]!).singletonWord
            have hs : rawFrame00Block5216.size=256 := beq_iff_eq.mp rawFrame00Block5216_size_checked
            have hh := of_decide_eq_true rawFrame00Block5217_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5217[255]!).singletonWord<(rawFrame00Block5218[0]!).singletonWord
            have hs : rawFrame00Block5217.size=256 := beq_iff_eq.mp rawFrame00Block5217_size_checked
            have hh := of_decide_eq_true rawFrame00Block5218_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5218[255]!).singletonWord<(rawFrame00Block5219[0]!).singletonWord
            have hs : rawFrame00Block5218.size=256 := beq_iff_eq.mp rawFrame00Block5218_size_checked
            have hh := of_decide_eq_true rawFrame00Block5219_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5219[255]!).singletonWord<(rawFrame00Block5220[0]!).singletonWord
            have hs : rawFrame00Block5219.size=256 := beq_iff_eq.mp rawFrame00Block5219_size_checked
            have hh := of_decide_eq_true rawFrame00Block5220_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5220[255]!).singletonWord<(rawFrame00Block5221[0]!).singletonWord
            have hs : rawFrame00Block5220.size=256 := beq_iff_eq.mp rawFrame00Block5220_size_checked
            have hh := of_decide_eq_true rawFrame00Block5221_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5221[255]!).singletonWord<(rawFrame00Block5222[0]!).singletonWord
            have hs : rawFrame00Block5221.size=256 := beq_iff_eq.mp rawFrame00Block5221_size_checked
            have hh := of_decide_eq_true rawFrame00Block5222_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5222[255]!).singletonWord<(rawFrame00Block5223[0]!).singletonWord
            have hs : rawFrame00Block5222.size=256 := beq_iff_eq.mp rawFrame00Block5222_size_checked
            have hh := of_decide_eq_true rawFrame00Block5223_boundary_checked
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
            change (rawFrame00Block5223[255]!).singletonWord<(rawFrame00Block5224[0]!).singletonWord
            have hs : rawFrame00Block5223.size=256 := beq_iff_eq.mp rawFrame00Block5223_size_checked
            have hh := of_decide_eq_true rawFrame00Block5224_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5224[255]!).singletonWord<(rawFrame00Block5225[0]!).singletonWord
            have hs : rawFrame00Block5224.size=256 := beq_iff_eq.mp rawFrame00Block5224_size_checked
            have hh := of_decide_eq_true rawFrame00Block5225_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5225[255]!).singletonWord<(rawFrame00Block5226[0]!).singletonWord
            have hs : rawFrame00Block5225.size=256 := beq_iff_eq.mp rawFrame00Block5225_size_checked
            have hh := of_decide_eq_true rawFrame00Block5226_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5226[255]!).singletonWord<(rawFrame00Block5227[0]!).singletonWord
            have hs : rawFrame00Block5226.size=256 := beq_iff_eq.mp rawFrame00Block5226_size_checked
            have hh := of_decide_eq_true rawFrame00Block5227_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5227[255]!).singletonWord<(rawFrame00Block5228[0]!).singletonWord
            have hs : rawFrame00Block5227.size=256 := beq_iff_eq.mp rawFrame00Block5227_size_checked
            have hh := of_decide_eq_true rawFrame00Block5228_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5228[255]!).singletonWord<(rawFrame00Block5229[0]!).singletonWord
            have hs : rawFrame00Block5228.size=256 := beq_iff_eq.mp rawFrame00Block5228_size_checked
            have hh := of_decide_eq_true rawFrame00Block5229_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5229[255]!).singletonWord<(rawFrame00Block5230[0]!).singletonWord
            have hs : rawFrame00Block5229.size=256 := beq_iff_eq.mp rawFrame00Block5229_size_checked
            have hh := of_decide_eq_true rawFrame00Block5230_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5230[255]!).singletonWord<(rawFrame00Block5231[0]!).singletonWord
            have hs : rawFrame00Block5230.size=256 := beq_iff_eq.mp rawFrame00Block5230_size_checked
            have hh := of_decide_eq_true rawFrame00Block5231_boundary_checked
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
            change (rawFrame00Block5231[255]!).singletonWord<(rawFrame00Block5232[0]!).singletonWord
            have hs : rawFrame00Block5231.size=256 := beq_iff_eq.mp rawFrame00Block5231_size_checked
            have hh := of_decide_eq_true rawFrame00Block5232_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5232[255]!).singletonWord<(rawFrame00Block5233[0]!).singletonWord
            have hs : rawFrame00Block5232.size=256 := beq_iff_eq.mp rawFrame00Block5232_size_checked
            have hh := of_decide_eq_true rawFrame00Block5233_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5233[255]!).singletonWord<(rawFrame00Block5234[0]!).singletonWord
            have hs : rawFrame00Block5233.size=256 := beq_iff_eq.mp rawFrame00Block5233_size_checked
            have hh := of_decide_eq_true rawFrame00Block5234_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5234[255]!).singletonWord<(rawFrame00Block5235[0]!).singletonWord
            have hs : rawFrame00Block5234.size=256 := beq_iff_eq.mp rawFrame00Block5234_size_checked
            have hh := of_decide_eq_true rawFrame00Block5235_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5235[255]!).singletonWord<(rawFrame00Block5236[0]!).singletonWord
            have hs : rawFrame00Block5235.size=256 := beq_iff_eq.mp rawFrame00Block5235_size_checked
            have hh := of_decide_eq_true rawFrame00Block5236_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5236[255]!).singletonWord<(rawFrame00Block5237[0]!).singletonWord
            have hs : rawFrame00Block5236.size=256 := beq_iff_eq.mp rawFrame00Block5236_size_checked
            have hh := of_decide_eq_true rawFrame00Block5237_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5237[255]!).singletonWord<(rawFrame00Block5238[0]!).singletonWord
            have hs : rawFrame00Block5237.size=256 := beq_iff_eq.mp rawFrame00Block5237_size_checked
            have hh := of_decide_eq_true rawFrame00Block5238_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5238[255]!).singletonWord<(rawFrame00Block5239[0]!).singletonWord
            have hs : rawFrame00Block5238.size=256 := beq_iff_eq.mp rawFrame00Block5238_size_checked
            have hh := of_decide_eq_true rawFrame00Block5239_boundary_checked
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
            change (rawFrame00Block5239[255]!).singletonWord<(rawFrame00Block5240[0]!).singletonWord
            have hs : rawFrame00Block5239.size=256 := beq_iff_eq.mp rawFrame00Block5239_size_checked
            have hh := of_decide_eq_true rawFrame00Block5240_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5240[255]!).singletonWord<(rawFrame00Block5241[0]!).singletonWord
            have hs : rawFrame00Block5240.size=256 := beq_iff_eq.mp rawFrame00Block5240_size_checked
            have hh := of_decide_eq_true rawFrame00Block5241_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5241[255]!).singletonWord<(rawFrame00Block5242[0]!).singletonWord
            have hs : rawFrame00Block5241.size=256 := beq_iff_eq.mp rawFrame00Block5241_size_checked
            have hh := of_decide_eq_true rawFrame00Block5242_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5242[255]!).singletonWord<(rawFrame00Block5243[0]!).singletonWord
            have hs : rawFrame00Block5242.size=256 := beq_iff_eq.mp rawFrame00Block5242_size_checked
            have hh := of_decide_eq_true rawFrame00Block5243_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5243[255]!).singletonWord<(rawFrame00Block5244[0]!).singletonWord
            have hs : rawFrame00Block5243.size=256 := beq_iff_eq.mp rawFrame00Block5243_size_checked
            have hh := of_decide_eq_true rawFrame00Block5244_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5244[255]!).singletonWord<(rawFrame00Block5245[0]!).singletonWord
            have hs : rawFrame00Block5244.size=256 := beq_iff_eq.mp rawFrame00Block5244_size_checked
            have hh := of_decide_eq_true rawFrame00Block5245_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5245[255]!).singletonWord<(rawFrame00Block5246[0]!).singletonWord
            have hs : rawFrame00Block5245.size=256 := beq_iff_eq.mp rawFrame00Block5245_size_checked
            have hh := of_decide_eq_true rawFrame00Block5246_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5246[255]!).singletonWord<(rawFrame00Block5247[0]!).singletonWord
            have hs : rawFrame00Block5246.size=256 := beq_iff_eq.mp rawFrame00Block5246_size_checked
            have hh := of_decide_eq_true rawFrame00Block5247_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00163_checked
#print axioms RawPart00163_size
#print axioms RawPart00163_boundary

end TanukiP62.RawSyndromeCover.CertificateData
