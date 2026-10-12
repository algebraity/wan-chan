import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00005Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part005Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part004Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00005_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00005Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0160=true
              exact rawFrame00Block0160_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0161=true
              exact rawFrame00Block0161_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0162=true
              exact rawFrame00Block0162_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0163=true
              exact rawFrame00Block0163_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0164=true
              exact rawFrame00Block0164_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0165=true
              exact rawFrame00Block0165_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0166=true
              exact rawFrame00Block0166_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0167=true
              exact rawFrame00Block0167_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0168=true
              exact rawFrame00Block0168_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0169=true
              exact rawFrame00Block0169_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0170=true
              exact rawFrame00Block0170_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0171=true
              exact rawFrame00Block0171_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0172=true
              exact rawFrame00Block0172_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0173=true
              exact rawFrame00Block0173_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0174=true
              exact rawFrame00Block0174_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0175=true
              exact rawFrame00Block0175_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0176=true
              exact rawFrame00Block0176_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0177=true
              exact rawFrame00Block0177_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0178=true
              exact rawFrame00Block0178_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0179=true
              exact rawFrame00Block0179_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0180=true
              exact rawFrame00Block0180_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0181=true
              exact rawFrame00Block0181_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0182=true
              exact rawFrame00Block0182_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0183=true
              exact rawFrame00Block0183_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0184=true
              exact rawFrame00Block0184_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0185=true
              exact rawFrame00Block0185_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0186=true
              exact rawFrame00Block0186_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0187=true
              exact rawFrame00Block0187_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0188=true
              exact rawFrame00Block0188_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0189=true
              exact rawFrame00Block0189_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0190=true
              exact rawFrame00Block0190_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0191=true
              exact rawFrame00Block0191_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00005Lookup b)=true
    rw [show rawPart00005Lookup b=#[] by simp only [rawPart00005Lookup,if_neg hc]]
    rfl

theorem RawPart00005_size (b : Nat) (hb : b<32) : (rawPart00005Lookup b).size=min 256 (1562275-256*(160+b)) := by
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
              change rawFrame00Block0160.size=min 256 (1562275-256*(160+0))
              have he : min 256 (1562275-256*(160+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0160_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0161.size=min 256 (1562275-256*(160+1))
              have he : min 256 (1562275-256*(160+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0161_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0162.size=min 256 (1562275-256*(160+2))
              have he : min 256 (1562275-256*(160+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0162_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0163.size=min 256 (1562275-256*(160+3))
              have he : min 256 (1562275-256*(160+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0163_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0164.size=min 256 (1562275-256*(160+4))
              have he : min 256 (1562275-256*(160+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0164_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0165.size=min 256 (1562275-256*(160+5))
              have he : min 256 (1562275-256*(160+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0165_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0166.size=min 256 (1562275-256*(160+6))
              have he : min 256 (1562275-256*(160+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0166_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0167.size=min 256 (1562275-256*(160+7))
              have he : min 256 (1562275-256*(160+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0167_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0168.size=min 256 (1562275-256*(160+8))
              have he : min 256 (1562275-256*(160+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0168_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0169.size=min 256 (1562275-256*(160+9))
              have he : min 256 (1562275-256*(160+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0169_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0170.size=min 256 (1562275-256*(160+10))
              have he : min 256 (1562275-256*(160+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0170_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0171.size=min 256 (1562275-256*(160+11))
              have he : min 256 (1562275-256*(160+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0171_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0172.size=min 256 (1562275-256*(160+12))
              have he : min 256 (1562275-256*(160+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0172_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0173.size=min 256 (1562275-256*(160+13))
              have he : min 256 (1562275-256*(160+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0173_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0174.size=min 256 (1562275-256*(160+14))
              have he : min 256 (1562275-256*(160+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0174_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0175.size=min 256 (1562275-256*(160+15))
              have he : min 256 (1562275-256*(160+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0175_size_checked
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
              change rawFrame00Block0176.size=min 256 (1562275-256*(160+16))
              have he : min 256 (1562275-256*(160+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0176_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0177.size=min 256 (1562275-256*(160+17))
              have he : min 256 (1562275-256*(160+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0177_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0178.size=min 256 (1562275-256*(160+18))
              have he : min 256 (1562275-256*(160+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0178_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0179.size=min 256 (1562275-256*(160+19))
              have he : min 256 (1562275-256*(160+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0179_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0180.size=min 256 (1562275-256*(160+20))
              have he : min 256 (1562275-256*(160+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0180_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0181.size=min 256 (1562275-256*(160+21))
              have he : min 256 (1562275-256*(160+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0181_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0182.size=min 256 (1562275-256*(160+22))
              have he : min 256 (1562275-256*(160+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0182_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0183.size=min 256 (1562275-256*(160+23))
              have he : min 256 (1562275-256*(160+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0183_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0184.size=min 256 (1562275-256*(160+24))
              have he : min 256 (1562275-256*(160+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0184_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0185.size=min 256 (1562275-256*(160+25))
              have he : min 256 (1562275-256*(160+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0185_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0186.size=min 256 (1562275-256*(160+26))
              have he : min 256 (1562275-256*(160+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0186_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0187.size=min 256 (1562275-256*(160+27))
              have he : min 256 (1562275-256*(160+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0187_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0188.size=min 256 (1562275-256*(160+28))
              have he : min 256 (1562275-256*(160+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0188_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0189.size=min 256 (1562275-256*(160+29))
              have he : min 256 (1562275-256*(160+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0189_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0190.size=min 256 (1562275-256*(160+30))
              have he : min 256 (1562275-256*(160+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0190_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0191.size=min 256 (1562275-256*(160+31))
              have he : min 256 (1562275-256*(160+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0191_size_checked
  ·
    have he : 1562275≤256*(160+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00005Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00005_boundary (b : Nat) (hb : b<32) (hpos : 0<160+b) (hactive : 256*(160+b)<1562275) :
    ((if b=0 then rawPart00005Previous else rawPart00005Lookup (b-1))[255]!).singletonWord <
      ((rawPart00005Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0159[255]!).singletonWord<(rawFrame00Block0160[0]!).singletonWord
            have hs : rawFrame00Block0159.size=256 := beq_iff_eq.mp rawFrame00Block0159_size_checked
            have hh := of_decide_eq_true rawFrame00Block0160_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0160[255]!).singletonWord<(rawFrame00Block0161[0]!).singletonWord
            have hs : rawFrame00Block0160.size=256 := beq_iff_eq.mp rawFrame00Block0160_size_checked
            have hh := of_decide_eq_true rawFrame00Block0161_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0161[255]!).singletonWord<(rawFrame00Block0162[0]!).singletonWord
            have hs : rawFrame00Block0161.size=256 := beq_iff_eq.mp rawFrame00Block0161_size_checked
            have hh := of_decide_eq_true rawFrame00Block0162_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0162[255]!).singletonWord<(rawFrame00Block0163[0]!).singletonWord
            have hs : rawFrame00Block0162.size=256 := beq_iff_eq.mp rawFrame00Block0162_size_checked
            have hh := of_decide_eq_true rawFrame00Block0163_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0163[255]!).singletonWord<(rawFrame00Block0164[0]!).singletonWord
            have hs : rawFrame00Block0163.size=256 := beq_iff_eq.mp rawFrame00Block0163_size_checked
            have hh := of_decide_eq_true rawFrame00Block0164_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0164[255]!).singletonWord<(rawFrame00Block0165[0]!).singletonWord
            have hs : rawFrame00Block0164.size=256 := beq_iff_eq.mp rawFrame00Block0164_size_checked
            have hh := of_decide_eq_true rawFrame00Block0165_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0165[255]!).singletonWord<(rawFrame00Block0166[0]!).singletonWord
            have hs : rawFrame00Block0165.size=256 := beq_iff_eq.mp rawFrame00Block0165_size_checked
            have hh := of_decide_eq_true rawFrame00Block0166_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0166[255]!).singletonWord<(rawFrame00Block0167[0]!).singletonWord
            have hs : rawFrame00Block0166.size=256 := beq_iff_eq.mp rawFrame00Block0166_size_checked
            have hh := of_decide_eq_true rawFrame00Block0167_boundary_checked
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
            change (rawFrame00Block0167[255]!).singletonWord<(rawFrame00Block0168[0]!).singletonWord
            have hs : rawFrame00Block0167.size=256 := beq_iff_eq.mp rawFrame00Block0167_size_checked
            have hh := of_decide_eq_true rawFrame00Block0168_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0168[255]!).singletonWord<(rawFrame00Block0169[0]!).singletonWord
            have hs : rawFrame00Block0168.size=256 := beq_iff_eq.mp rawFrame00Block0168_size_checked
            have hh := of_decide_eq_true rawFrame00Block0169_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0169[255]!).singletonWord<(rawFrame00Block0170[0]!).singletonWord
            have hs : rawFrame00Block0169.size=256 := beq_iff_eq.mp rawFrame00Block0169_size_checked
            have hh := of_decide_eq_true rawFrame00Block0170_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0170[255]!).singletonWord<(rawFrame00Block0171[0]!).singletonWord
            have hs : rawFrame00Block0170.size=256 := beq_iff_eq.mp rawFrame00Block0170_size_checked
            have hh := of_decide_eq_true rawFrame00Block0171_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0171[255]!).singletonWord<(rawFrame00Block0172[0]!).singletonWord
            have hs : rawFrame00Block0171.size=256 := beq_iff_eq.mp rawFrame00Block0171_size_checked
            have hh := of_decide_eq_true rawFrame00Block0172_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0172[255]!).singletonWord<(rawFrame00Block0173[0]!).singletonWord
            have hs : rawFrame00Block0172.size=256 := beq_iff_eq.mp rawFrame00Block0172_size_checked
            have hh := of_decide_eq_true rawFrame00Block0173_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0173[255]!).singletonWord<(rawFrame00Block0174[0]!).singletonWord
            have hs : rawFrame00Block0173.size=256 := beq_iff_eq.mp rawFrame00Block0173_size_checked
            have hh := of_decide_eq_true rawFrame00Block0174_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0174[255]!).singletonWord<(rawFrame00Block0175[0]!).singletonWord
            have hs : rawFrame00Block0174.size=256 := beq_iff_eq.mp rawFrame00Block0174_size_checked
            have hh := of_decide_eq_true rawFrame00Block0175_boundary_checked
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
            change (rawFrame00Block0175[255]!).singletonWord<(rawFrame00Block0176[0]!).singletonWord
            have hs : rawFrame00Block0175.size=256 := beq_iff_eq.mp rawFrame00Block0175_size_checked
            have hh := of_decide_eq_true rawFrame00Block0176_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0176[255]!).singletonWord<(rawFrame00Block0177[0]!).singletonWord
            have hs : rawFrame00Block0176.size=256 := beq_iff_eq.mp rawFrame00Block0176_size_checked
            have hh := of_decide_eq_true rawFrame00Block0177_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0177[255]!).singletonWord<(rawFrame00Block0178[0]!).singletonWord
            have hs : rawFrame00Block0177.size=256 := beq_iff_eq.mp rawFrame00Block0177_size_checked
            have hh := of_decide_eq_true rawFrame00Block0178_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0178[255]!).singletonWord<(rawFrame00Block0179[0]!).singletonWord
            have hs : rawFrame00Block0178.size=256 := beq_iff_eq.mp rawFrame00Block0178_size_checked
            have hh := of_decide_eq_true rawFrame00Block0179_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0179[255]!).singletonWord<(rawFrame00Block0180[0]!).singletonWord
            have hs : rawFrame00Block0179.size=256 := beq_iff_eq.mp rawFrame00Block0179_size_checked
            have hh := of_decide_eq_true rawFrame00Block0180_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0180[255]!).singletonWord<(rawFrame00Block0181[0]!).singletonWord
            have hs : rawFrame00Block0180.size=256 := beq_iff_eq.mp rawFrame00Block0180_size_checked
            have hh := of_decide_eq_true rawFrame00Block0181_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0181[255]!).singletonWord<(rawFrame00Block0182[0]!).singletonWord
            have hs : rawFrame00Block0181.size=256 := beq_iff_eq.mp rawFrame00Block0181_size_checked
            have hh := of_decide_eq_true rawFrame00Block0182_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0182[255]!).singletonWord<(rawFrame00Block0183[0]!).singletonWord
            have hs : rawFrame00Block0182.size=256 := beq_iff_eq.mp rawFrame00Block0182_size_checked
            have hh := of_decide_eq_true rawFrame00Block0183_boundary_checked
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
            change (rawFrame00Block0183[255]!).singletonWord<(rawFrame00Block0184[0]!).singletonWord
            have hs : rawFrame00Block0183.size=256 := beq_iff_eq.mp rawFrame00Block0183_size_checked
            have hh := of_decide_eq_true rawFrame00Block0184_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0184[255]!).singletonWord<(rawFrame00Block0185[0]!).singletonWord
            have hs : rawFrame00Block0184.size=256 := beq_iff_eq.mp rawFrame00Block0184_size_checked
            have hh := of_decide_eq_true rawFrame00Block0185_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0185[255]!).singletonWord<(rawFrame00Block0186[0]!).singletonWord
            have hs : rawFrame00Block0185.size=256 := beq_iff_eq.mp rawFrame00Block0185_size_checked
            have hh := of_decide_eq_true rawFrame00Block0186_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0186[255]!).singletonWord<(rawFrame00Block0187[0]!).singletonWord
            have hs : rawFrame00Block0186.size=256 := beq_iff_eq.mp rawFrame00Block0186_size_checked
            have hh := of_decide_eq_true rawFrame00Block0187_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0187[255]!).singletonWord<(rawFrame00Block0188[0]!).singletonWord
            have hs : rawFrame00Block0187.size=256 := beq_iff_eq.mp rawFrame00Block0187_size_checked
            have hh := of_decide_eq_true rawFrame00Block0188_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0188[255]!).singletonWord<(rawFrame00Block0189[0]!).singletonWord
            have hs : rawFrame00Block0188.size=256 := beq_iff_eq.mp rawFrame00Block0188_size_checked
            have hh := of_decide_eq_true rawFrame00Block0189_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0189[255]!).singletonWord<(rawFrame00Block0190[0]!).singletonWord
            have hs : rawFrame00Block0189.size=256 := beq_iff_eq.mp rawFrame00Block0189_size_checked
            have hh := of_decide_eq_true rawFrame00Block0190_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0190[255]!).singletonWord<(rawFrame00Block0191[0]!).singletonWord
            have hs : rawFrame00Block0190.size=256 := beq_iff_eq.mp rawFrame00Block0190_size_checked
            have hh := of_decide_eq_true rawFrame00Block0191_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00005_checked
#print axioms RawPart00005_size
#print axioms RawPart00005_boundary

end TanukiP62.RawSyndromeCover.CertificateData
