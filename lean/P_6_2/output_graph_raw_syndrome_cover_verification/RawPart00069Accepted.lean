import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00069Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part069Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part068Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00069_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00069Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2208=true
              exact rawFrame00Block2208_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2209=true
              exact rawFrame00Block2209_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2210=true
              exact rawFrame00Block2210_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2211=true
              exact rawFrame00Block2211_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2212=true
              exact rawFrame00Block2212_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2213=true
              exact rawFrame00Block2213_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2214=true
              exact rawFrame00Block2214_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2215=true
              exact rawFrame00Block2215_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2216=true
              exact rawFrame00Block2216_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2217=true
              exact rawFrame00Block2217_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2218=true
              exact rawFrame00Block2218_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2219=true
              exact rawFrame00Block2219_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2220=true
              exact rawFrame00Block2220_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2221=true
              exact rawFrame00Block2221_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2222=true
              exact rawFrame00Block2222_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2223=true
              exact rawFrame00Block2223_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2224=true
              exact rawFrame00Block2224_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2225=true
              exact rawFrame00Block2225_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2226=true
              exact rawFrame00Block2226_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2227=true
              exact rawFrame00Block2227_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2228=true
              exact rawFrame00Block2228_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2229=true
              exact rawFrame00Block2229_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2230=true
              exact rawFrame00Block2230_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2231=true
              exact rawFrame00Block2231_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2232=true
              exact rawFrame00Block2232_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2233=true
              exact rawFrame00Block2233_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2234=true
              exact rawFrame00Block2234_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2235=true
              exact rawFrame00Block2235_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2236=true
              exact rawFrame00Block2236_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2237=true
              exact rawFrame00Block2237_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2238=true
              exact rawFrame00Block2238_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2239=true
              exact rawFrame00Block2239_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00069Lookup b)=true
    rw [show rawPart00069Lookup b=#[] by simp only [rawPart00069Lookup,if_neg hc]]
    rfl

theorem RawPart00069_size (b : Nat) (hb : b<32) : (rawPart00069Lookup b).size=min 256 (1562275-256*(2208+b)) := by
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
              change rawFrame00Block2208.size=min 256 (1562275-256*(2208+0))
              have he : min 256 (1562275-256*(2208+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2208_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2209.size=min 256 (1562275-256*(2208+1))
              have he : min 256 (1562275-256*(2208+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2209_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2210.size=min 256 (1562275-256*(2208+2))
              have he : min 256 (1562275-256*(2208+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2210_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2211.size=min 256 (1562275-256*(2208+3))
              have he : min 256 (1562275-256*(2208+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2211_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2212.size=min 256 (1562275-256*(2208+4))
              have he : min 256 (1562275-256*(2208+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2212_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2213.size=min 256 (1562275-256*(2208+5))
              have he : min 256 (1562275-256*(2208+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2213_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2214.size=min 256 (1562275-256*(2208+6))
              have he : min 256 (1562275-256*(2208+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2214_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2215.size=min 256 (1562275-256*(2208+7))
              have he : min 256 (1562275-256*(2208+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2215_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2216.size=min 256 (1562275-256*(2208+8))
              have he : min 256 (1562275-256*(2208+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2216_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2217.size=min 256 (1562275-256*(2208+9))
              have he : min 256 (1562275-256*(2208+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2217_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2218.size=min 256 (1562275-256*(2208+10))
              have he : min 256 (1562275-256*(2208+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2218_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2219.size=min 256 (1562275-256*(2208+11))
              have he : min 256 (1562275-256*(2208+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2219_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2220.size=min 256 (1562275-256*(2208+12))
              have he : min 256 (1562275-256*(2208+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2220_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2221.size=min 256 (1562275-256*(2208+13))
              have he : min 256 (1562275-256*(2208+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2221_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2222.size=min 256 (1562275-256*(2208+14))
              have he : min 256 (1562275-256*(2208+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2222_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2223.size=min 256 (1562275-256*(2208+15))
              have he : min 256 (1562275-256*(2208+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2223_size_checked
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
              change rawFrame00Block2224.size=min 256 (1562275-256*(2208+16))
              have he : min 256 (1562275-256*(2208+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2224_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2225.size=min 256 (1562275-256*(2208+17))
              have he : min 256 (1562275-256*(2208+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2225_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2226.size=min 256 (1562275-256*(2208+18))
              have he : min 256 (1562275-256*(2208+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2226_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2227.size=min 256 (1562275-256*(2208+19))
              have he : min 256 (1562275-256*(2208+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2227_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2228.size=min 256 (1562275-256*(2208+20))
              have he : min 256 (1562275-256*(2208+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2228_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2229.size=min 256 (1562275-256*(2208+21))
              have he : min 256 (1562275-256*(2208+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2229_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2230.size=min 256 (1562275-256*(2208+22))
              have he : min 256 (1562275-256*(2208+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2230_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2231.size=min 256 (1562275-256*(2208+23))
              have he : min 256 (1562275-256*(2208+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2231_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2232.size=min 256 (1562275-256*(2208+24))
              have he : min 256 (1562275-256*(2208+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2232_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2233.size=min 256 (1562275-256*(2208+25))
              have he : min 256 (1562275-256*(2208+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2233_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2234.size=min 256 (1562275-256*(2208+26))
              have he : min 256 (1562275-256*(2208+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2234_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2235.size=min 256 (1562275-256*(2208+27))
              have he : min 256 (1562275-256*(2208+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2235_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2236.size=min 256 (1562275-256*(2208+28))
              have he : min 256 (1562275-256*(2208+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2236_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2237.size=min 256 (1562275-256*(2208+29))
              have he : min 256 (1562275-256*(2208+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2237_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2238.size=min 256 (1562275-256*(2208+30))
              have he : min 256 (1562275-256*(2208+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2238_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2239.size=min 256 (1562275-256*(2208+31))
              have he : min 256 (1562275-256*(2208+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2239_size_checked
  ·
    have he : 1562275≤256*(2208+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00069Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00069_boundary (b : Nat) (hb : b<32) (hpos : 0<2208+b) (hactive : 256*(2208+b)<1562275) :
    ((if b=0 then rawPart00069Previous else rawPart00069Lookup (b-1))[255]!).singletonWord <
      ((rawPart00069Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2207[255]!).singletonWord<(rawFrame00Block2208[0]!).singletonWord
            have hs : rawFrame00Block2207.size=256 := beq_iff_eq.mp rawFrame00Block2207_size_checked
            have hh := of_decide_eq_true rawFrame00Block2208_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2208[255]!).singletonWord<(rawFrame00Block2209[0]!).singletonWord
            have hs : rawFrame00Block2208.size=256 := beq_iff_eq.mp rawFrame00Block2208_size_checked
            have hh := of_decide_eq_true rawFrame00Block2209_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2209[255]!).singletonWord<(rawFrame00Block2210[0]!).singletonWord
            have hs : rawFrame00Block2209.size=256 := beq_iff_eq.mp rawFrame00Block2209_size_checked
            have hh := of_decide_eq_true rawFrame00Block2210_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2210[255]!).singletonWord<(rawFrame00Block2211[0]!).singletonWord
            have hs : rawFrame00Block2210.size=256 := beq_iff_eq.mp rawFrame00Block2210_size_checked
            have hh := of_decide_eq_true rawFrame00Block2211_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2211[255]!).singletonWord<(rawFrame00Block2212[0]!).singletonWord
            have hs : rawFrame00Block2211.size=256 := beq_iff_eq.mp rawFrame00Block2211_size_checked
            have hh := of_decide_eq_true rawFrame00Block2212_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2212[255]!).singletonWord<(rawFrame00Block2213[0]!).singletonWord
            have hs : rawFrame00Block2212.size=256 := beq_iff_eq.mp rawFrame00Block2212_size_checked
            have hh := of_decide_eq_true rawFrame00Block2213_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2213[255]!).singletonWord<(rawFrame00Block2214[0]!).singletonWord
            have hs : rawFrame00Block2213.size=256 := beq_iff_eq.mp rawFrame00Block2213_size_checked
            have hh := of_decide_eq_true rawFrame00Block2214_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2214[255]!).singletonWord<(rawFrame00Block2215[0]!).singletonWord
            have hs : rawFrame00Block2214.size=256 := beq_iff_eq.mp rawFrame00Block2214_size_checked
            have hh := of_decide_eq_true rawFrame00Block2215_boundary_checked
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
            change (rawFrame00Block2215[255]!).singletonWord<(rawFrame00Block2216[0]!).singletonWord
            have hs : rawFrame00Block2215.size=256 := beq_iff_eq.mp rawFrame00Block2215_size_checked
            have hh := of_decide_eq_true rawFrame00Block2216_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2216[255]!).singletonWord<(rawFrame00Block2217[0]!).singletonWord
            have hs : rawFrame00Block2216.size=256 := beq_iff_eq.mp rawFrame00Block2216_size_checked
            have hh := of_decide_eq_true rawFrame00Block2217_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2217[255]!).singletonWord<(rawFrame00Block2218[0]!).singletonWord
            have hs : rawFrame00Block2217.size=256 := beq_iff_eq.mp rawFrame00Block2217_size_checked
            have hh := of_decide_eq_true rawFrame00Block2218_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2218[255]!).singletonWord<(rawFrame00Block2219[0]!).singletonWord
            have hs : rawFrame00Block2218.size=256 := beq_iff_eq.mp rawFrame00Block2218_size_checked
            have hh := of_decide_eq_true rawFrame00Block2219_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2219[255]!).singletonWord<(rawFrame00Block2220[0]!).singletonWord
            have hs : rawFrame00Block2219.size=256 := beq_iff_eq.mp rawFrame00Block2219_size_checked
            have hh := of_decide_eq_true rawFrame00Block2220_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2220[255]!).singletonWord<(rawFrame00Block2221[0]!).singletonWord
            have hs : rawFrame00Block2220.size=256 := beq_iff_eq.mp rawFrame00Block2220_size_checked
            have hh := of_decide_eq_true rawFrame00Block2221_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2221[255]!).singletonWord<(rawFrame00Block2222[0]!).singletonWord
            have hs : rawFrame00Block2221.size=256 := beq_iff_eq.mp rawFrame00Block2221_size_checked
            have hh := of_decide_eq_true rawFrame00Block2222_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2222[255]!).singletonWord<(rawFrame00Block2223[0]!).singletonWord
            have hs : rawFrame00Block2222.size=256 := beq_iff_eq.mp rawFrame00Block2222_size_checked
            have hh := of_decide_eq_true rawFrame00Block2223_boundary_checked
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
            change (rawFrame00Block2223[255]!).singletonWord<(rawFrame00Block2224[0]!).singletonWord
            have hs : rawFrame00Block2223.size=256 := beq_iff_eq.mp rawFrame00Block2223_size_checked
            have hh := of_decide_eq_true rawFrame00Block2224_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2224[255]!).singletonWord<(rawFrame00Block2225[0]!).singletonWord
            have hs : rawFrame00Block2224.size=256 := beq_iff_eq.mp rawFrame00Block2224_size_checked
            have hh := of_decide_eq_true rawFrame00Block2225_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2225[255]!).singletonWord<(rawFrame00Block2226[0]!).singletonWord
            have hs : rawFrame00Block2225.size=256 := beq_iff_eq.mp rawFrame00Block2225_size_checked
            have hh := of_decide_eq_true rawFrame00Block2226_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2226[255]!).singletonWord<(rawFrame00Block2227[0]!).singletonWord
            have hs : rawFrame00Block2226.size=256 := beq_iff_eq.mp rawFrame00Block2226_size_checked
            have hh := of_decide_eq_true rawFrame00Block2227_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2227[255]!).singletonWord<(rawFrame00Block2228[0]!).singletonWord
            have hs : rawFrame00Block2227.size=256 := beq_iff_eq.mp rawFrame00Block2227_size_checked
            have hh := of_decide_eq_true rawFrame00Block2228_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2228[255]!).singletonWord<(rawFrame00Block2229[0]!).singletonWord
            have hs : rawFrame00Block2228.size=256 := beq_iff_eq.mp rawFrame00Block2228_size_checked
            have hh := of_decide_eq_true rawFrame00Block2229_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2229[255]!).singletonWord<(rawFrame00Block2230[0]!).singletonWord
            have hs : rawFrame00Block2229.size=256 := beq_iff_eq.mp rawFrame00Block2229_size_checked
            have hh := of_decide_eq_true rawFrame00Block2230_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2230[255]!).singletonWord<(rawFrame00Block2231[0]!).singletonWord
            have hs : rawFrame00Block2230.size=256 := beq_iff_eq.mp rawFrame00Block2230_size_checked
            have hh := of_decide_eq_true rawFrame00Block2231_boundary_checked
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
            change (rawFrame00Block2231[255]!).singletonWord<(rawFrame00Block2232[0]!).singletonWord
            have hs : rawFrame00Block2231.size=256 := beq_iff_eq.mp rawFrame00Block2231_size_checked
            have hh := of_decide_eq_true rawFrame00Block2232_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2232[255]!).singletonWord<(rawFrame00Block2233[0]!).singletonWord
            have hs : rawFrame00Block2232.size=256 := beq_iff_eq.mp rawFrame00Block2232_size_checked
            have hh := of_decide_eq_true rawFrame00Block2233_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2233[255]!).singletonWord<(rawFrame00Block2234[0]!).singletonWord
            have hs : rawFrame00Block2233.size=256 := beq_iff_eq.mp rawFrame00Block2233_size_checked
            have hh := of_decide_eq_true rawFrame00Block2234_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2234[255]!).singletonWord<(rawFrame00Block2235[0]!).singletonWord
            have hs : rawFrame00Block2234.size=256 := beq_iff_eq.mp rawFrame00Block2234_size_checked
            have hh := of_decide_eq_true rawFrame00Block2235_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2235[255]!).singletonWord<(rawFrame00Block2236[0]!).singletonWord
            have hs : rawFrame00Block2235.size=256 := beq_iff_eq.mp rawFrame00Block2235_size_checked
            have hh := of_decide_eq_true rawFrame00Block2236_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2236[255]!).singletonWord<(rawFrame00Block2237[0]!).singletonWord
            have hs : rawFrame00Block2236.size=256 := beq_iff_eq.mp rawFrame00Block2236_size_checked
            have hh := of_decide_eq_true rawFrame00Block2237_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2237[255]!).singletonWord<(rawFrame00Block2238[0]!).singletonWord
            have hs : rawFrame00Block2237.size=256 := beq_iff_eq.mp rawFrame00Block2237_size_checked
            have hh := of_decide_eq_true rawFrame00Block2238_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2238[255]!).singletonWord<(rawFrame00Block2239[0]!).singletonWord
            have hs : rawFrame00Block2238.size=256 := beq_iff_eq.mp rawFrame00Block2238_size_checked
            have hh := of_decide_eq_true rawFrame00Block2239_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00069_checked
#print axioms RawPart00069_size
#print axioms RawPart00069_boundary

end TanukiP62.RawSyndromeCover.CertificateData
