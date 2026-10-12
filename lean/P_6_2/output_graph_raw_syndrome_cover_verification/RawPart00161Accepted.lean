import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00161Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part161Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part160Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00161_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00161Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5152=true
              exact rawFrame00Block5152_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5153=true
              exact rawFrame00Block5153_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5154=true
              exact rawFrame00Block5154_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5155=true
              exact rawFrame00Block5155_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5156=true
              exact rawFrame00Block5156_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5157=true
              exact rawFrame00Block5157_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5158=true
              exact rawFrame00Block5158_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5159=true
              exact rawFrame00Block5159_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5160=true
              exact rawFrame00Block5160_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5161=true
              exact rawFrame00Block5161_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5162=true
              exact rawFrame00Block5162_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5163=true
              exact rawFrame00Block5163_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5164=true
              exact rawFrame00Block5164_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5165=true
              exact rawFrame00Block5165_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5166=true
              exact rawFrame00Block5166_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5167=true
              exact rawFrame00Block5167_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5168=true
              exact rawFrame00Block5168_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5169=true
              exact rawFrame00Block5169_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5170=true
              exact rawFrame00Block5170_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5171=true
              exact rawFrame00Block5171_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5172=true
              exact rawFrame00Block5172_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5173=true
              exact rawFrame00Block5173_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5174=true
              exact rawFrame00Block5174_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5175=true
              exact rawFrame00Block5175_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5176=true
              exact rawFrame00Block5176_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5177=true
              exact rawFrame00Block5177_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5178=true
              exact rawFrame00Block5178_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5179=true
              exact rawFrame00Block5179_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5180=true
              exact rawFrame00Block5180_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5181=true
              exact rawFrame00Block5181_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5182=true
              exact rawFrame00Block5182_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5183=true
              exact rawFrame00Block5183_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00161Lookup b)=true
    rw [show rawPart00161Lookup b=#[] by simp only [rawPart00161Lookup,if_neg hc]]
    rfl

theorem RawPart00161_size (b : Nat) (hb : b<32) : (rawPart00161Lookup b).size=min 256 (1562275-256*(5152+b)) := by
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
              change rawFrame00Block5152.size=min 256 (1562275-256*(5152+0))
              have he : min 256 (1562275-256*(5152+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5152_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5153.size=min 256 (1562275-256*(5152+1))
              have he : min 256 (1562275-256*(5152+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5153_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5154.size=min 256 (1562275-256*(5152+2))
              have he : min 256 (1562275-256*(5152+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5154_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5155.size=min 256 (1562275-256*(5152+3))
              have he : min 256 (1562275-256*(5152+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5155_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5156.size=min 256 (1562275-256*(5152+4))
              have he : min 256 (1562275-256*(5152+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5156_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5157.size=min 256 (1562275-256*(5152+5))
              have he : min 256 (1562275-256*(5152+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5157_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5158.size=min 256 (1562275-256*(5152+6))
              have he : min 256 (1562275-256*(5152+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5158_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5159.size=min 256 (1562275-256*(5152+7))
              have he : min 256 (1562275-256*(5152+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5159_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5160.size=min 256 (1562275-256*(5152+8))
              have he : min 256 (1562275-256*(5152+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5160_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5161.size=min 256 (1562275-256*(5152+9))
              have he : min 256 (1562275-256*(5152+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5161_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5162.size=min 256 (1562275-256*(5152+10))
              have he : min 256 (1562275-256*(5152+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5162_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5163.size=min 256 (1562275-256*(5152+11))
              have he : min 256 (1562275-256*(5152+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5163_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5164.size=min 256 (1562275-256*(5152+12))
              have he : min 256 (1562275-256*(5152+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5164_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5165.size=min 256 (1562275-256*(5152+13))
              have he : min 256 (1562275-256*(5152+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5165_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5166.size=min 256 (1562275-256*(5152+14))
              have he : min 256 (1562275-256*(5152+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5166_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5167.size=min 256 (1562275-256*(5152+15))
              have he : min 256 (1562275-256*(5152+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5167_size_checked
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
              change rawFrame00Block5168.size=min 256 (1562275-256*(5152+16))
              have he : min 256 (1562275-256*(5152+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5168_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5169.size=min 256 (1562275-256*(5152+17))
              have he : min 256 (1562275-256*(5152+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5169_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5170.size=min 256 (1562275-256*(5152+18))
              have he : min 256 (1562275-256*(5152+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5170_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5171.size=min 256 (1562275-256*(5152+19))
              have he : min 256 (1562275-256*(5152+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5171_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5172.size=min 256 (1562275-256*(5152+20))
              have he : min 256 (1562275-256*(5152+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5172_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5173.size=min 256 (1562275-256*(5152+21))
              have he : min 256 (1562275-256*(5152+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5173_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5174.size=min 256 (1562275-256*(5152+22))
              have he : min 256 (1562275-256*(5152+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5174_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5175.size=min 256 (1562275-256*(5152+23))
              have he : min 256 (1562275-256*(5152+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5175_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5176.size=min 256 (1562275-256*(5152+24))
              have he : min 256 (1562275-256*(5152+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5176_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5177.size=min 256 (1562275-256*(5152+25))
              have he : min 256 (1562275-256*(5152+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5177_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5178.size=min 256 (1562275-256*(5152+26))
              have he : min 256 (1562275-256*(5152+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5178_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5179.size=min 256 (1562275-256*(5152+27))
              have he : min 256 (1562275-256*(5152+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5179_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5180.size=min 256 (1562275-256*(5152+28))
              have he : min 256 (1562275-256*(5152+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5180_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5181.size=min 256 (1562275-256*(5152+29))
              have he : min 256 (1562275-256*(5152+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5181_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5182.size=min 256 (1562275-256*(5152+30))
              have he : min 256 (1562275-256*(5152+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5182_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5183.size=min 256 (1562275-256*(5152+31))
              have he : min 256 (1562275-256*(5152+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5183_size_checked
  ·
    have he : 1562275≤256*(5152+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00161Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00161_boundary (b : Nat) (hb : b<32) (hpos : 0<5152+b) (hactive : 256*(5152+b)<1562275) :
    ((if b=0 then rawPart00161Previous else rawPart00161Lookup (b-1))[255]!).singletonWord <
      ((rawPart00161Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5151[255]!).singletonWord<(rawFrame00Block5152[0]!).singletonWord
            have hs : rawFrame00Block5151.size=256 := beq_iff_eq.mp rawFrame00Block5151_size_checked
            have hh := of_decide_eq_true rawFrame00Block5152_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5152[255]!).singletonWord<(rawFrame00Block5153[0]!).singletonWord
            have hs : rawFrame00Block5152.size=256 := beq_iff_eq.mp rawFrame00Block5152_size_checked
            have hh := of_decide_eq_true rawFrame00Block5153_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5153[255]!).singletonWord<(rawFrame00Block5154[0]!).singletonWord
            have hs : rawFrame00Block5153.size=256 := beq_iff_eq.mp rawFrame00Block5153_size_checked
            have hh := of_decide_eq_true rawFrame00Block5154_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5154[255]!).singletonWord<(rawFrame00Block5155[0]!).singletonWord
            have hs : rawFrame00Block5154.size=256 := beq_iff_eq.mp rawFrame00Block5154_size_checked
            have hh := of_decide_eq_true rawFrame00Block5155_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5155[255]!).singletonWord<(rawFrame00Block5156[0]!).singletonWord
            have hs : rawFrame00Block5155.size=256 := beq_iff_eq.mp rawFrame00Block5155_size_checked
            have hh := of_decide_eq_true rawFrame00Block5156_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5156[255]!).singletonWord<(rawFrame00Block5157[0]!).singletonWord
            have hs : rawFrame00Block5156.size=256 := beq_iff_eq.mp rawFrame00Block5156_size_checked
            have hh := of_decide_eq_true rawFrame00Block5157_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5157[255]!).singletonWord<(rawFrame00Block5158[0]!).singletonWord
            have hs : rawFrame00Block5157.size=256 := beq_iff_eq.mp rawFrame00Block5157_size_checked
            have hh := of_decide_eq_true rawFrame00Block5158_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5158[255]!).singletonWord<(rawFrame00Block5159[0]!).singletonWord
            have hs : rawFrame00Block5158.size=256 := beq_iff_eq.mp rawFrame00Block5158_size_checked
            have hh := of_decide_eq_true rawFrame00Block5159_boundary_checked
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
            change (rawFrame00Block5159[255]!).singletonWord<(rawFrame00Block5160[0]!).singletonWord
            have hs : rawFrame00Block5159.size=256 := beq_iff_eq.mp rawFrame00Block5159_size_checked
            have hh := of_decide_eq_true rawFrame00Block5160_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5160[255]!).singletonWord<(rawFrame00Block5161[0]!).singletonWord
            have hs : rawFrame00Block5160.size=256 := beq_iff_eq.mp rawFrame00Block5160_size_checked
            have hh := of_decide_eq_true rawFrame00Block5161_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5161[255]!).singletonWord<(rawFrame00Block5162[0]!).singletonWord
            have hs : rawFrame00Block5161.size=256 := beq_iff_eq.mp rawFrame00Block5161_size_checked
            have hh := of_decide_eq_true rawFrame00Block5162_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5162[255]!).singletonWord<(rawFrame00Block5163[0]!).singletonWord
            have hs : rawFrame00Block5162.size=256 := beq_iff_eq.mp rawFrame00Block5162_size_checked
            have hh := of_decide_eq_true rawFrame00Block5163_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5163[255]!).singletonWord<(rawFrame00Block5164[0]!).singletonWord
            have hs : rawFrame00Block5163.size=256 := beq_iff_eq.mp rawFrame00Block5163_size_checked
            have hh := of_decide_eq_true rawFrame00Block5164_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5164[255]!).singletonWord<(rawFrame00Block5165[0]!).singletonWord
            have hs : rawFrame00Block5164.size=256 := beq_iff_eq.mp rawFrame00Block5164_size_checked
            have hh := of_decide_eq_true rawFrame00Block5165_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5165[255]!).singletonWord<(rawFrame00Block5166[0]!).singletonWord
            have hs : rawFrame00Block5165.size=256 := beq_iff_eq.mp rawFrame00Block5165_size_checked
            have hh := of_decide_eq_true rawFrame00Block5166_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5166[255]!).singletonWord<(rawFrame00Block5167[0]!).singletonWord
            have hs : rawFrame00Block5166.size=256 := beq_iff_eq.mp rawFrame00Block5166_size_checked
            have hh := of_decide_eq_true rawFrame00Block5167_boundary_checked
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
            change (rawFrame00Block5167[255]!).singletonWord<(rawFrame00Block5168[0]!).singletonWord
            have hs : rawFrame00Block5167.size=256 := beq_iff_eq.mp rawFrame00Block5167_size_checked
            have hh := of_decide_eq_true rawFrame00Block5168_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5168[255]!).singletonWord<(rawFrame00Block5169[0]!).singletonWord
            have hs : rawFrame00Block5168.size=256 := beq_iff_eq.mp rawFrame00Block5168_size_checked
            have hh := of_decide_eq_true rawFrame00Block5169_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5169[255]!).singletonWord<(rawFrame00Block5170[0]!).singletonWord
            have hs : rawFrame00Block5169.size=256 := beq_iff_eq.mp rawFrame00Block5169_size_checked
            have hh := of_decide_eq_true rawFrame00Block5170_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5170[255]!).singletonWord<(rawFrame00Block5171[0]!).singletonWord
            have hs : rawFrame00Block5170.size=256 := beq_iff_eq.mp rawFrame00Block5170_size_checked
            have hh := of_decide_eq_true rawFrame00Block5171_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5171[255]!).singletonWord<(rawFrame00Block5172[0]!).singletonWord
            have hs : rawFrame00Block5171.size=256 := beq_iff_eq.mp rawFrame00Block5171_size_checked
            have hh := of_decide_eq_true rawFrame00Block5172_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5172[255]!).singletonWord<(rawFrame00Block5173[0]!).singletonWord
            have hs : rawFrame00Block5172.size=256 := beq_iff_eq.mp rawFrame00Block5172_size_checked
            have hh := of_decide_eq_true rawFrame00Block5173_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5173[255]!).singletonWord<(rawFrame00Block5174[0]!).singletonWord
            have hs : rawFrame00Block5173.size=256 := beq_iff_eq.mp rawFrame00Block5173_size_checked
            have hh := of_decide_eq_true rawFrame00Block5174_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5174[255]!).singletonWord<(rawFrame00Block5175[0]!).singletonWord
            have hs : rawFrame00Block5174.size=256 := beq_iff_eq.mp rawFrame00Block5174_size_checked
            have hh := of_decide_eq_true rawFrame00Block5175_boundary_checked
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
            change (rawFrame00Block5175[255]!).singletonWord<(rawFrame00Block5176[0]!).singletonWord
            have hs : rawFrame00Block5175.size=256 := beq_iff_eq.mp rawFrame00Block5175_size_checked
            have hh := of_decide_eq_true rawFrame00Block5176_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5176[255]!).singletonWord<(rawFrame00Block5177[0]!).singletonWord
            have hs : rawFrame00Block5176.size=256 := beq_iff_eq.mp rawFrame00Block5176_size_checked
            have hh := of_decide_eq_true rawFrame00Block5177_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5177[255]!).singletonWord<(rawFrame00Block5178[0]!).singletonWord
            have hs : rawFrame00Block5177.size=256 := beq_iff_eq.mp rawFrame00Block5177_size_checked
            have hh := of_decide_eq_true rawFrame00Block5178_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5178[255]!).singletonWord<(rawFrame00Block5179[0]!).singletonWord
            have hs : rawFrame00Block5178.size=256 := beq_iff_eq.mp rawFrame00Block5178_size_checked
            have hh := of_decide_eq_true rawFrame00Block5179_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5179[255]!).singletonWord<(rawFrame00Block5180[0]!).singletonWord
            have hs : rawFrame00Block5179.size=256 := beq_iff_eq.mp rawFrame00Block5179_size_checked
            have hh := of_decide_eq_true rawFrame00Block5180_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5180[255]!).singletonWord<(rawFrame00Block5181[0]!).singletonWord
            have hs : rawFrame00Block5180.size=256 := beq_iff_eq.mp rawFrame00Block5180_size_checked
            have hh := of_decide_eq_true rawFrame00Block5181_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5181[255]!).singletonWord<(rawFrame00Block5182[0]!).singletonWord
            have hs : rawFrame00Block5181.size=256 := beq_iff_eq.mp rawFrame00Block5181_size_checked
            have hh := of_decide_eq_true rawFrame00Block5182_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5182[255]!).singletonWord<(rawFrame00Block5183[0]!).singletonWord
            have hs : rawFrame00Block5182.size=256 := beq_iff_eq.mp rawFrame00Block5182_size_checked
            have hh := of_decide_eq_true rawFrame00Block5183_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00161_checked
#print axioms RawPart00161_size
#print axioms RawPart00161_boundary

end TanukiP62.RawSyndromeCover.CertificateData
