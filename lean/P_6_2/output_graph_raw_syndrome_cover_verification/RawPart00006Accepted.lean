import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00006Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part006Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part005Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00006_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00006Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0192=true
              exact rawFrame00Block0192_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0193=true
              exact rawFrame00Block0193_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0194=true
              exact rawFrame00Block0194_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0195=true
              exact rawFrame00Block0195_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0196=true
              exact rawFrame00Block0196_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0197=true
              exact rawFrame00Block0197_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0198=true
              exact rawFrame00Block0198_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0199=true
              exact rawFrame00Block0199_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0200=true
              exact rawFrame00Block0200_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0201=true
              exact rawFrame00Block0201_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0202=true
              exact rawFrame00Block0202_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0203=true
              exact rawFrame00Block0203_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0204=true
              exact rawFrame00Block0204_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0205=true
              exact rawFrame00Block0205_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0206=true
              exact rawFrame00Block0206_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0207=true
              exact rawFrame00Block0207_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0208=true
              exact rawFrame00Block0208_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0209=true
              exact rawFrame00Block0209_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0210=true
              exact rawFrame00Block0210_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0211=true
              exact rawFrame00Block0211_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0212=true
              exact rawFrame00Block0212_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0213=true
              exact rawFrame00Block0213_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0214=true
              exact rawFrame00Block0214_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0215=true
              exact rawFrame00Block0215_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0216=true
              exact rawFrame00Block0216_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0217=true
              exact rawFrame00Block0217_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0218=true
              exact rawFrame00Block0218_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0219=true
              exact rawFrame00Block0219_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0220=true
              exact rawFrame00Block0220_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0221=true
              exact rawFrame00Block0221_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0222=true
              exact rawFrame00Block0222_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0223=true
              exact rawFrame00Block0223_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00006Lookup b)=true
    rw [show rawPart00006Lookup b=#[] by simp only [rawPart00006Lookup,if_neg hc]]
    rfl

theorem RawPart00006_size (b : Nat) (hb : b<32) : (rawPart00006Lookup b).size=min 256 (1562275-256*(192+b)) := by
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
              change rawFrame00Block0192.size=min 256 (1562275-256*(192+0))
              have he : min 256 (1562275-256*(192+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0192_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0193.size=min 256 (1562275-256*(192+1))
              have he : min 256 (1562275-256*(192+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0193_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0194.size=min 256 (1562275-256*(192+2))
              have he : min 256 (1562275-256*(192+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0194_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0195.size=min 256 (1562275-256*(192+3))
              have he : min 256 (1562275-256*(192+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0195_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0196.size=min 256 (1562275-256*(192+4))
              have he : min 256 (1562275-256*(192+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0196_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0197.size=min 256 (1562275-256*(192+5))
              have he : min 256 (1562275-256*(192+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0197_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0198.size=min 256 (1562275-256*(192+6))
              have he : min 256 (1562275-256*(192+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0198_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0199.size=min 256 (1562275-256*(192+7))
              have he : min 256 (1562275-256*(192+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0199_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0200.size=min 256 (1562275-256*(192+8))
              have he : min 256 (1562275-256*(192+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0200_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0201.size=min 256 (1562275-256*(192+9))
              have he : min 256 (1562275-256*(192+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0201_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0202.size=min 256 (1562275-256*(192+10))
              have he : min 256 (1562275-256*(192+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0202_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0203.size=min 256 (1562275-256*(192+11))
              have he : min 256 (1562275-256*(192+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0203_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0204.size=min 256 (1562275-256*(192+12))
              have he : min 256 (1562275-256*(192+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0204_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0205.size=min 256 (1562275-256*(192+13))
              have he : min 256 (1562275-256*(192+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0205_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0206.size=min 256 (1562275-256*(192+14))
              have he : min 256 (1562275-256*(192+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0206_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0207.size=min 256 (1562275-256*(192+15))
              have he : min 256 (1562275-256*(192+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0207_size_checked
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
              change rawFrame00Block0208.size=min 256 (1562275-256*(192+16))
              have he : min 256 (1562275-256*(192+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0208_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0209.size=min 256 (1562275-256*(192+17))
              have he : min 256 (1562275-256*(192+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0209_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0210.size=min 256 (1562275-256*(192+18))
              have he : min 256 (1562275-256*(192+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0210_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0211.size=min 256 (1562275-256*(192+19))
              have he : min 256 (1562275-256*(192+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0211_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0212.size=min 256 (1562275-256*(192+20))
              have he : min 256 (1562275-256*(192+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0212_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0213.size=min 256 (1562275-256*(192+21))
              have he : min 256 (1562275-256*(192+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0213_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0214.size=min 256 (1562275-256*(192+22))
              have he : min 256 (1562275-256*(192+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0214_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0215.size=min 256 (1562275-256*(192+23))
              have he : min 256 (1562275-256*(192+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0215_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0216.size=min 256 (1562275-256*(192+24))
              have he : min 256 (1562275-256*(192+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0216_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0217.size=min 256 (1562275-256*(192+25))
              have he : min 256 (1562275-256*(192+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0217_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0218.size=min 256 (1562275-256*(192+26))
              have he : min 256 (1562275-256*(192+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0218_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0219.size=min 256 (1562275-256*(192+27))
              have he : min 256 (1562275-256*(192+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0219_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0220.size=min 256 (1562275-256*(192+28))
              have he : min 256 (1562275-256*(192+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0220_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0221.size=min 256 (1562275-256*(192+29))
              have he : min 256 (1562275-256*(192+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0221_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0222.size=min 256 (1562275-256*(192+30))
              have he : min 256 (1562275-256*(192+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0222_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0223.size=min 256 (1562275-256*(192+31))
              have he : min 256 (1562275-256*(192+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0223_size_checked
  ·
    have he : 1562275≤256*(192+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00006Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00006_boundary (b : Nat) (hb : b<32) (hpos : 0<192+b) (hactive : 256*(192+b)<1562275) :
    ((if b=0 then rawPart00006Previous else rawPart00006Lookup (b-1))[255]!).singletonWord <
      ((rawPart00006Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0191[255]!).singletonWord<(rawFrame00Block0192[0]!).singletonWord
            have hs : rawFrame00Block0191.size=256 := beq_iff_eq.mp rawFrame00Block0191_size_checked
            have hh := of_decide_eq_true rawFrame00Block0192_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0192[255]!).singletonWord<(rawFrame00Block0193[0]!).singletonWord
            have hs : rawFrame00Block0192.size=256 := beq_iff_eq.mp rawFrame00Block0192_size_checked
            have hh := of_decide_eq_true rawFrame00Block0193_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0193[255]!).singletonWord<(rawFrame00Block0194[0]!).singletonWord
            have hs : rawFrame00Block0193.size=256 := beq_iff_eq.mp rawFrame00Block0193_size_checked
            have hh := of_decide_eq_true rawFrame00Block0194_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0194[255]!).singletonWord<(rawFrame00Block0195[0]!).singletonWord
            have hs : rawFrame00Block0194.size=256 := beq_iff_eq.mp rawFrame00Block0194_size_checked
            have hh := of_decide_eq_true rawFrame00Block0195_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0195[255]!).singletonWord<(rawFrame00Block0196[0]!).singletonWord
            have hs : rawFrame00Block0195.size=256 := beq_iff_eq.mp rawFrame00Block0195_size_checked
            have hh := of_decide_eq_true rawFrame00Block0196_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0196[255]!).singletonWord<(rawFrame00Block0197[0]!).singletonWord
            have hs : rawFrame00Block0196.size=256 := beq_iff_eq.mp rawFrame00Block0196_size_checked
            have hh := of_decide_eq_true rawFrame00Block0197_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0197[255]!).singletonWord<(rawFrame00Block0198[0]!).singletonWord
            have hs : rawFrame00Block0197.size=256 := beq_iff_eq.mp rawFrame00Block0197_size_checked
            have hh := of_decide_eq_true rawFrame00Block0198_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0198[255]!).singletonWord<(rawFrame00Block0199[0]!).singletonWord
            have hs : rawFrame00Block0198.size=256 := beq_iff_eq.mp rawFrame00Block0198_size_checked
            have hh := of_decide_eq_true rawFrame00Block0199_boundary_checked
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
            change (rawFrame00Block0199[255]!).singletonWord<(rawFrame00Block0200[0]!).singletonWord
            have hs : rawFrame00Block0199.size=256 := beq_iff_eq.mp rawFrame00Block0199_size_checked
            have hh := of_decide_eq_true rawFrame00Block0200_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0200[255]!).singletonWord<(rawFrame00Block0201[0]!).singletonWord
            have hs : rawFrame00Block0200.size=256 := beq_iff_eq.mp rawFrame00Block0200_size_checked
            have hh := of_decide_eq_true rawFrame00Block0201_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0201[255]!).singletonWord<(rawFrame00Block0202[0]!).singletonWord
            have hs : rawFrame00Block0201.size=256 := beq_iff_eq.mp rawFrame00Block0201_size_checked
            have hh := of_decide_eq_true rawFrame00Block0202_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0202[255]!).singletonWord<(rawFrame00Block0203[0]!).singletonWord
            have hs : rawFrame00Block0202.size=256 := beq_iff_eq.mp rawFrame00Block0202_size_checked
            have hh := of_decide_eq_true rawFrame00Block0203_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0203[255]!).singletonWord<(rawFrame00Block0204[0]!).singletonWord
            have hs : rawFrame00Block0203.size=256 := beq_iff_eq.mp rawFrame00Block0203_size_checked
            have hh := of_decide_eq_true rawFrame00Block0204_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0204[255]!).singletonWord<(rawFrame00Block0205[0]!).singletonWord
            have hs : rawFrame00Block0204.size=256 := beq_iff_eq.mp rawFrame00Block0204_size_checked
            have hh := of_decide_eq_true rawFrame00Block0205_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0205[255]!).singletonWord<(rawFrame00Block0206[0]!).singletonWord
            have hs : rawFrame00Block0205.size=256 := beq_iff_eq.mp rawFrame00Block0205_size_checked
            have hh := of_decide_eq_true rawFrame00Block0206_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0206[255]!).singletonWord<(rawFrame00Block0207[0]!).singletonWord
            have hs : rawFrame00Block0206.size=256 := beq_iff_eq.mp rawFrame00Block0206_size_checked
            have hh := of_decide_eq_true rawFrame00Block0207_boundary_checked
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
            change (rawFrame00Block0207[255]!).singletonWord<(rawFrame00Block0208[0]!).singletonWord
            have hs : rawFrame00Block0207.size=256 := beq_iff_eq.mp rawFrame00Block0207_size_checked
            have hh := of_decide_eq_true rawFrame00Block0208_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0208[255]!).singletonWord<(rawFrame00Block0209[0]!).singletonWord
            have hs : rawFrame00Block0208.size=256 := beq_iff_eq.mp rawFrame00Block0208_size_checked
            have hh := of_decide_eq_true rawFrame00Block0209_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0209[255]!).singletonWord<(rawFrame00Block0210[0]!).singletonWord
            have hs : rawFrame00Block0209.size=256 := beq_iff_eq.mp rawFrame00Block0209_size_checked
            have hh := of_decide_eq_true rawFrame00Block0210_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0210[255]!).singletonWord<(rawFrame00Block0211[0]!).singletonWord
            have hs : rawFrame00Block0210.size=256 := beq_iff_eq.mp rawFrame00Block0210_size_checked
            have hh := of_decide_eq_true rawFrame00Block0211_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0211[255]!).singletonWord<(rawFrame00Block0212[0]!).singletonWord
            have hs : rawFrame00Block0211.size=256 := beq_iff_eq.mp rawFrame00Block0211_size_checked
            have hh := of_decide_eq_true rawFrame00Block0212_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0212[255]!).singletonWord<(rawFrame00Block0213[0]!).singletonWord
            have hs : rawFrame00Block0212.size=256 := beq_iff_eq.mp rawFrame00Block0212_size_checked
            have hh := of_decide_eq_true rawFrame00Block0213_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0213[255]!).singletonWord<(rawFrame00Block0214[0]!).singletonWord
            have hs : rawFrame00Block0213.size=256 := beq_iff_eq.mp rawFrame00Block0213_size_checked
            have hh := of_decide_eq_true rawFrame00Block0214_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0214[255]!).singletonWord<(rawFrame00Block0215[0]!).singletonWord
            have hs : rawFrame00Block0214.size=256 := beq_iff_eq.mp rawFrame00Block0214_size_checked
            have hh := of_decide_eq_true rawFrame00Block0215_boundary_checked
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
            change (rawFrame00Block0215[255]!).singletonWord<(rawFrame00Block0216[0]!).singletonWord
            have hs : rawFrame00Block0215.size=256 := beq_iff_eq.mp rawFrame00Block0215_size_checked
            have hh := of_decide_eq_true rawFrame00Block0216_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0216[255]!).singletonWord<(rawFrame00Block0217[0]!).singletonWord
            have hs : rawFrame00Block0216.size=256 := beq_iff_eq.mp rawFrame00Block0216_size_checked
            have hh := of_decide_eq_true rawFrame00Block0217_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0217[255]!).singletonWord<(rawFrame00Block0218[0]!).singletonWord
            have hs : rawFrame00Block0217.size=256 := beq_iff_eq.mp rawFrame00Block0217_size_checked
            have hh := of_decide_eq_true rawFrame00Block0218_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0218[255]!).singletonWord<(rawFrame00Block0219[0]!).singletonWord
            have hs : rawFrame00Block0218.size=256 := beq_iff_eq.mp rawFrame00Block0218_size_checked
            have hh := of_decide_eq_true rawFrame00Block0219_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0219[255]!).singletonWord<(rawFrame00Block0220[0]!).singletonWord
            have hs : rawFrame00Block0219.size=256 := beq_iff_eq.mp rawFrame00Block0219_size_checked
            have hh := of_decide_eq_true rawFrame00Block0220_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0220[255]!).singletonWord<(rawFrame00Block0221[0]!).singletonWord
            have hs : rawFrame00Block0220.size=256 := beq_iff_eq.mp rawFrame00Block0220_size_checked
            have hh := of_decide_eq_true rawFrame00Block0221_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0221[255]!).singletonWord<(rawFrame00Block0222[0]!).singletonWord
            have hs : rawFrame00Block0221.size=256 := beq_iff_eq.mp rawFrame00Block0221_size_checked
            have hh := of_decide_eq_true rawFrame00Block0222_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0222[255]!).singletonWord<(rawFrame00Block0223[0]!).singletonWord
            have hs : rawFrame00Block0222.size=256 := beq_iff_eq.mp rawFrame00Block0222_size_checked
            have hh := of_decide_eq_true rawFrame00Block0223_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00006_checked
#print axioms RawPart00006_size
#print axioms RawPart00006_boundary

end TanukiP62.RawSyndromeCover.CertificateData
