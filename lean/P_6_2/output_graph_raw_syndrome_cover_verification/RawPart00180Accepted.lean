import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00180Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part180Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part179Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00180_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00180Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5760=true
              exact rawFrame00Block5760_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5761=true
              exact rawFrame00Block5761_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5762=true
              exact rawFrame00Block5762_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5763=true
              exact rawFrame00Block5763_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5764=true
              exact rawFrame00Block5764_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5765=true
              exact rawFrame00Block5765_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5766=true
              exact rawFrame00Block5766_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5767=true
              exact rawFrame00Block5767_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5768=true
              exact rawFrame00Block5768_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5769=true
              exact rawFrame00Block5769_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5770=true
              exact rawFrame00Block5770_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5771=true
              exact rawFrame00Block5771_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5772=true
              exact rawFrame00Block5772_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5773=true
              exact rawFrame00Block5773_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5774=true
              exact rawFrame00Block5774_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5775=true
              exact rawFrame00Block5775_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5776=true
              exact rawFrame00Block5776_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5777=true
              exact rawFrame00Block5777_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5778=true
              exact rawFrame00Block5778_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5779=true
              exact rawFrame00Block5779_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5780=true
              exact rawFrame00Block5780_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5781=true
              exact rawFrame00Block5781_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5782=true
              exact rawFrame00Block5782_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5783=true
              exact rawFrame00Block5783_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5784=true
              exact rawFrame00Block5784_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5785=true
              exact rawFrame00Block5785_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5786=true
              exact rawFrame00Block5786_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5787=true
              exact rawFrame00Block5787_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5788=true
              exact rawFrame00Block5788_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5789=true
              exact rawFrame00Block5789_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5790=true
              exact rawFrame00Block5790_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5791=true
              exact rawFrame00Block5791_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00180Lookup b)=true
    rw [show rawPart00180Lookup b=#[] by simp only [rawPart00180Lookup,if_neg hc]]
    rfl

theorem RawPart00180_size (b : Nat) (hb : b<32) : (rawPart00180Lookup b).size=min 256 (1562275-256*(5760+b)) := by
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
              change rawFrame00Block5760.size=min 256 (1562275-256*(5760+0))
              have he : min 256 (1562275-256*(5760+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5760_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5761.size=min 256 (1562275-256*(5760+1))
              have he : min 256 (1562275-256*(5760+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5761_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5762.size=min 256 (1562275-256*(5760+2))
              have he : min 256 (1562275-256*(5760+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5762_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5763.size=min 256 (1562275-256*(5760+3))
              have he : min 256 (1562275-256*(5760+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5763_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5764.size=min 256 (1562275-256*(5760+4))
              have he : min 256 (1562275-256*(5760+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5764_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5765.size=min 256 (1562275-256*(5760+5))
              have he : min 256 (1562275-256*(5760+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5765_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5766.size=min 256 (1562275-256*(5760+6))
              have he : min 256 (1562275-256*(5760+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5766_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5767.size=min 256 (1562275-256*(5760+7))
              have he : min 256 (1562275-256*(5760+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5767_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5768.size=min 256 (1562275-256*(5760+8))
              have he : min 256 (1562275-256*(5760+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5768_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5769.size=min 256 (1562275-256*(5760+9))
              have he : min 256 (1562275-256*(5760+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5769_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5770.size=min 256 (1562275-256*(5760+10))
              have he : min 256 (1562275-256*(5760+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5770_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5771.size=min 256 (1562275-256*(5760+11))
              have he : min 256 (1562275-256*(5760+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5771_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5772.size=min 256 (1562275-256*(5760+12))
              have he : min 256 (1562275-256*(5760+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5772_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5773.size=min 256 (1562275-256*(5760+13))
              have he : min 256 (1562275-256*(5760+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5773_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5774.size=min 256 (1562275-256*(5760+14))
              have he : min 256 (1562275-256*(5760+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5774_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5775.size=min 256 (1562275-256*(5760+15))
              have he : min 256 (1562275-256*(5760+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5775_size_checked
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
              change rawFrame00Block5776.size=min 256 (1562275-256*(5760+16))
              have he : min 256 (1562275-256*(5760+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5776_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5777.size=min 256 (1562275-256*(5760+17))
              have he : min 256 (1562275-256*(5760+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5777_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5778.size=min 256 (1562275-256*(5760+18))
              have he : min 256 (1562275-256*(5760+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5778_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5779.size=min 256 (1562275-256*(5760+19))
              have he : min 256 (1562275-256*(5760+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5779_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5780.size=min 256 (1562275-256*(5760+20))
              have he : min 256 (1562275-256*(5760+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5780_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5781.size=min 256 (1562275-256*(5760+21))
              have he : min 256 (1562275-256*(5760+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5781_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5782.size=min 256 (1562275-256*(5760+22))
              have he : min 256 (1562275-256*(5760+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5782_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5783.size=min 256 (1562275-256*(5760+23))
              have he : min 256 (1562275-256*(5760+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5783_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5784.size=min 256 (1562275-256*(5760+24))
              have he : min 256 (1562275-256*(5760+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5784_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5785.size=min 256 (1562275-256*(5760+25))
              have he : min 256 (1562275-256*(5760+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5785_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5786.size=min 256 (1562275-256*(5760+26))
              have he : min 256 (1562275-256*(5760+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5786_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5787.size=min 256 (1562275-256*(5760+27))
              have he : min 256 (1562275-256*(5760+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5787_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5788.size=min 256 (1562275-256*(5760+28))
              have he : min 256 (1562275-256*(5760+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5788_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5789.size=min 256 (1562275-256*(5760+29))
              have he : min 256 (1562275-256*(5760+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5789_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5790.size=min 256 (1562275-256*(5760+30))
              have he : min 256 (1562275-256*(5760+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5790_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5791.size=min 256 (1562275-256*(5760+31))
              have he : min 256 (1562275-256*(5760+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5791_size_checked
  ·
    have he : 1562275≤256*(5760+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00180Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00180_boundary (b : Nat) (hb : b<32) (hpos : 0<5760+b) (hactive : 256*(5760+b)<1562275) :
    ((if b=0 then rawPart00180Previous else rawPart00180Lookup (b-1))[255]!).singletonWord <
      ((rawPart00180Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5759[255]!).singletonWord<(rawFrame00Block5760[0]!).singletonWord
            have hs : rawFrame00Block5759.size=256 := beq_iff_eq.mp rawFrame00Block5759_size_checked
            have hh := of_decide_eq_true rawFrame00Block5760_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5760[255]!).singletonWord<(rawFrame00Block5761[0]!).singletonWord
            have hs : rawFrame00Block5760.size=256 := beq_iff_eq.mp rawFrame00Block5760_size_checked
            have hh := of_decide_eq_true rawFrame00Block5761_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5761[255]!).singletonWord<(rawFrame00Block5762[0]!).singletonWord
            have hs : rawFrame00Block5761.size=256 := beq_iff_eq.mp rawFrame00Block5761_size_checked
            have hh := of_decide_eq_true rawFrame00Block5762_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5762[255]!).singletonWord<(rawFrame00Block5763[0]!).singletonWord
            have hs : rawFrame00Block5762.size=256 := beq_iff_eq.mp rawFrame00Block5762_size_checked
            have hh := of_decide_eq_true rawFrame00Block5763_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5763[255]!).singletonWord<(rawFrame00Block5764[0]!).singletonWord
            have hs : rawFrame00Block5763.size=256 := beq_iff_eq.mp rawFrame00Block5763_size_checked
            have hh := of_decide_eq_true rawFrame00Block5764_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5764[255]!).singletonWord<(rawFrame00Block5765[0]!).singletonWord
            have hs : rawFrame00Block5764.size=256 := beq_iff_eq.mp rawFrame00Block5764_size_checked
            have hh := of_decide_eq_true rawFrame00Block5765_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5765[255]!).singletonWord<(rawFrame00Block5766[0]!).singletonWord
            have hs : rawFrame00Block5765.size=256 := beq_iff_eq.mp rawFrame00Block5765_size_checked
            have hh := of_decide_eq_true rawFrame00Block5766_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5766[255]!).singletonWord<(rawFrame00Block5767[0]!).singletonWord
            have hs : rawFrame00Block5766.size=256 := beq_iff_eq.mp rawFrame00Block5766_size_checked
            have hh := of_decide_eq_true rawFrame00Block5767_boundary_checked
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
            change (rawFrame00Block5767[255]!).singletonWord<(rawFrame00Block5768[0]!).singletonWord
            have hs : rawFrame00Block5767.size=256 := beq_iff_eq.mp rawFrame00Block5767_size_checked
            have hh := of_decide_eq_true rawFrame00Block5768_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5768[255]!).singletonWord<(rawFrame00Block5769[0]!).singletonWord
            have hs : rawFrame00Block5768.size=256 := beq_iff_eq.mp rawFrame00Block5768_size_checked
            have hh := of_decide_eq_true rawFrame00Block5769_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5769[255]!).singletonWord<(rawFrame00Block5770[0]!).singletonWord
            have hs : rawFrame00Block5769.size=256 := beq_iff_eq.mp rawFrame00Block5769_size_checked
            have hh := of_decide_eq_true rawFrame00Block5770_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5770[255]!).singletonWord<(rawFrame00Block5771[0]!).singletonWord
            have hs : rawFrame00Block5770.size=256 := beq_iff_eq.mp rawFrame00Block5770_size_checked
            have hh := of_decide_eq_true rawFrame00Block5771_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5771[255]!).singletonWord<(rawFrame00Block5772[0]!).singletonWord
            have hs : rawFrame00Block5771.size=256 := beq_iff_eq.mp rawFrame00Block5771_size_checked
            have hh := of_decide_eq_true rawFrame00Block5772_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5772[255]!).singletonWord<(rawFrame00Block5773[0]!).singletonWord
            have hs : rawFrame00Block5772.size=256 := beq_iff_eq.mp rawFrame00Block5772_size_checked
            have hh := of_decide_eq_true rawFrame00Block5773_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5773[255]!).singletonWord<(rawFrame00Block5774[0]!).singletonWord
            have hs : rawFrame00Block5773.size=256 := beq_iff_eq.mp rawFrame00Block5773_size_checked
            have hh := of_decide_eq_true rawFrame00Block5774_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5774[255]!).singletonWord<(rawFrame00Block5775[0]!).singletonWord
            have hs : rawFrame00Block5774.size=256 := beq_iff_eq.mp rawFrame00Block5774_size_checked
            have hh := of_decide_eq_true rawFrame00Block5775_boundary_checked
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
            change (rawFrame00Block5775[255]!).singletonWord<(rawFrame00Block5776[0]!).singletonWord
            have hs : rawFrame00Block5775.size=256 := beq_iff_eq.mp rawFrame00Block5775_size_checked
            have hh := of_decide_eq_true rawFrame00Block5776_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5776[255]!).singletonWord<(rawFrame00Block5777[0]!).singletonWord
            have hs : rawFrame00Block5776.size=256 := beq_iff_eq.mp rawFrame00Block5776_size_checked
            have hh := of_decide_eq_true rawFrame00Block5777_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5777[255]!).singletonWord<(rawFrame00Block5778[0]!).singletonWord
            have hs : rawFrame00Block5777.size=256 := beq_iff_eq.mp rawFrame00Block5777_size_checked
            have hh := of_decide_eq_true rawFrame00Block5778_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5778[255]!).singletonWord<(rawFrame00Block5779[0]!).singletonWord
            have hs : rawFrame00Block5778.size=256 := beq_iff_eq.mp rawFrame00Block5778_size_checked
            have hh := of_decide_eq_true rawFrame00Block5779_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5779[255]!).singletonWord<(rawFrame00Block5780[0]!).singletonWord
            have hs : rawFrame00Block5779.size=256 := beq_iff_eq.mp rawFrame00Block5779_size_checked
            have hh := of_decide_eq_true rawFrame00Block5780_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5780[255]!).singletonWord<(rawFrame00Block5781[0]!).singletonWord
            have hs : rawFrame00Block5780.size=256 := beq_iff_eq.mp rawFrame00Block5780_size_checked
            have hh := of_decide_eq_true rawFrame00Block5781_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5781[255]!).singletonWord<(rawFrame00Block5782[0]!).singletonWord
            have hs : rawFrame00Block5781.size=256 := beq_iff_eq.mp rawFrame00Block5781_size_checked
            have hh := of_decide_eq_true rawFrame00Block5782_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5782[255]!).singletonWord<(rawFrame00Block5783[0]!).singletonWord
            have hs : rawFrame00Block5782.size=256 := beq_iff_eq.mp rawFrame00Block5782_size_checked
            have hh := of_decide_eq_true rawFrame00Block5783_boundary_checked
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
            change (rawFrame00Block5783[255]!).singletonWord<(rawFrame00Block5784[0]!).singletonWord
            have hs : rawFrame00Block5783.size=256 := beq_iff_eq.mp rawFrame00Block5783_size_checked
            have hh := of_decide_eq_true rawFrame00Block5784_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5784[255]!).singletonWord<(rawFrame00Block5785[0]!).singletonWord
            have hs : rawFrame00Block5784.size=256 := beq_iff_eq.mp rawFrame00Block5784_size_checked
            have hh := of_decide_eq_true rawFrame00Block5785_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5785[255]!).singletonWord<(rawFrame00Block5786[0]!).singletonWord
            have hs : rawFrame00Block5785.size=256 := beq_iff_eq.mp rawFrame00Block5785_size_checked
            have hh := of_decide_eq_true rawFrame00Block5786_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5786[255]!).singletonWord<(rawFrame00Block5787[0]!).singletonWord
            have hs : rawFrame00Block5786.size=256 := beq_iff_eq.mp rawFrame00Block5786_size_checked
            have hh := of_decide_eq_true rawFrame00Block5787_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5787[255]!).singletonWord<(rawFrame00Block5788[0]!).singletonWord
            have hs : rawFrame00Block5787.size=256 := beq_iff_eq.mp rawFrame00Block5787_size_checked
            have hh := of_decide_eq_true rawFrame00Block5788_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5788[255]!).singletonWord<(rawFrame00Block5789[0]!).singletonWord
            have hs : rawFrame00Block5788.size=256 := beq_iff_eq.mp rawFrame00Block5788_size_checked
            have hh := of_decide_eq_true rawFrame00Block5789_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5789[255]!).singletonWord<(rawFrame00Block5790[0]!).singletonWord
            have hs : rawFrame00Block5789.size=256 := beq_iff_eq.mp rawFrame00Block5789_size_checked
            have hh := of_decide_eq_true rawFrame00Block5790_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5790[255]!).singletonWord<(rawFrame00Block5791[0]!).singletonWord
            have hs : rawFrame00Block5790.size=256 := beq_iff_eq.mp rawFrame00Block5790_size_checked
            have hh := of_decide_eq_true rawFrame00Block5791_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00180_checked
#print axioms RawPart00180_size
#print axioms RawPart00180_boundary

end TanukiP62.RawSyndromeCover.CertificateData
