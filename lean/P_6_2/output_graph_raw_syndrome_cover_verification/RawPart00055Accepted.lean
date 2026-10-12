import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00055Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part055Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part054Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00055_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00055Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1760=true
              exact rawFrame00Block1760_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1761=true
              exact rawFrame00Block1761_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1762=true
              exact rawFrame00Block1762_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1763=true
              exact rawFrame00Block1763_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1764=true
              exact rawFrame00Block1764_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1765=true
              exact rawFrame00Block1765_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1766=true
              exact rawFrame00Block1766_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1767=true
              exact rawFrame00Block1767_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1768=true
              exact rawFrame00Block1768_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1769=true
              exact rawFrame00Block1769_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1770=true
              exact rawFrame00Block1770_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1771=true
              exact rawFrame00Block1771_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1772=true
              exact rawFrame00Block1772_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1773=true
              exact rawFrame00Block1773_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1774=true
              exact rawFrame00Block1774_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1775=true
              exact rawFrame00Block1775_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1776=true
              exact rawFrame00Block1776_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1777=true
              exact rawFrame00Block1777_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1778=true
              exact rawFrame00Block1778_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1779=true
              exact rawFrame00Block1779_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1780=true
              exact rawFrame00Block1780_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1781=true
              exact rawFrame00Block1781_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1782=true
              exact rawFrame00Block1782_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1783=true
              exact rawFrame00Block1783_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1784=true
              exact rawFrame00Block1784_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1785=true
              exact rawFrame00Block1785_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1786=true
              exact rawFrame00Block1786_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1787=true
              exact rawFrame00Block1787_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1788=true
              exact rawFrame00Block1788_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1789=true
              exact rawFrame00Block1789_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1790=true
              exact rawFrame00Block1790_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1791=true
              exact rawFrame00Block1791_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00055Lookup b)=true
    rw [show rawPart00055Lookup b=#[] by simp only [rawPart00055Lookup,if_neg hc]]
    rfl

theorem RawPart00055_size (b : Nat) (hb : b<32) : (rawPart00055Lookup b).size=min 256 (1562275-256*(1760+b)) := by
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
              change rawFrame00Block1760.size=min 256 (1562275-256*(1760+0))
              have he : min 256 (1562275-256*(1760+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1760_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1761.size=min 256 (1562275-256*(1760+1))
              have he : min 256 (1562275-256*(1760+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1761_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1762.size=min 256 (1562275-256*(1760+2))
              have he : min 256 (1562275-256*(1760+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1762_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1763.size=min 256 (1562275-256*(1760+3))
              have he : min 256 (1562275-256*(1760+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1763_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1764.size=min 256 (1562275-256*(1760+4))
              have he : min 256 (1562275-256*(1760+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1764_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1765.size=min 256 (1562275-256*(1760+5))
              have he : min 256 (1562275-256*(1760+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1765_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1766.size=min 256 (1562275-256*(1760+6))
              have he : min 256 (1562275-256*(1760+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1766_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1767.size=min 256 (1562275-256*(1760+7))
              have he : min 256 (1562275-256*(1760+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1767_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1768.size=min 256 (1562275-256*(1760+8))
              have he : min 256 (1562275-256*(1760+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1768_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1769.size=min 256 (1562275-256*(1760+9))
              have he : min 256 (1562275-256*(1760+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1769_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1770.size=min 256 (1562275-256*(1760+10))
              have he : min 256 (1562275-256*(1760+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1770_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1771.size=min 256 (1562275-256*(1760+11))
              have he : min 256 (1562275-256*(1760+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1771_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1772.size=min 256 (1562275-256*(1760+12))
              have he : min 256 (1562275-256*(1760+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1772_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1773.size=min 256 (1562275-256*(1760+13))
              have he : min 256 (1562275-256*(1760+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1773_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1774.size=min 256 (1562275-256*(1760+14))
              have he : min 256 (1562275-256*(1760+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1774_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1775.size=min 256 (1562275-256*(1760+15))
              have he : min 256 (1562275-256*(1760+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1775_size_checked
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
              change rawFrame00Block1776.size=min 256 (1562275-256*(1760+16))
              have he : min 256 (1562275-256*(1760+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1776_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1777.size=min 256 (1562275-256*(1760+17))
              have he : min 256 (1562275-256*(1760+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1777_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1778.size=min 256 (1562275-256*(1760+18))
              have he : min 256 (1562275-256*(1760+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1778_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1779.size=min 256 (1562275-256*(1760+19))
              have he : min 256 (1562275-256*(1760+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1779_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1780.size=min 256 (1562275-256*(1760+20))
              have he : min 256 (1562275-256*(1760+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1780_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1781.size=min 256 (1562275-256*(1760+21))
              have he : min 256 (1562275-256*(1760+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1781_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1782.size=min 256 (1562275-256*(1760+22))
              have he : min 256 (1562275-256*(1760+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1782_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1783.size=min 256 (1562275-256*(1760+23))
              have he : min 256 (1562275-256*(1760+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1783_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1784.size=min 256 (1562275-256*(1760+24))
              have he : min 256 (1562275-256*(1760+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1784_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1785.size=min 256 (1562275-256*(1760+25))
              have he : min 256 (1562275-256*(1760+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1785_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1786.size=min 256 (1562275-256*(1760+26))
              have he : min 256 (1562275-256*(1760+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1786_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1787.size=min 256 (1562275-256*(1760+27))
              have he : min 256 (1562275-256*(1760+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1787_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1788.size=min 256 (1562275-256*(1760+28))
              have he : min 256 (1562275-256*(1760+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1788_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1789.size=min 256 (1562275-256*(1760+29))
              have he : min 256 (1562275-256*(1760+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1789_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1790.size=min 256 (1562275-256*(1760+30))
              have he : min 256 (1562275-256*(1760+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1790_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1791.size=min 256 (1562275-256*(1760+31))
              have he : min 256 (1562275-256*(1760+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1791_size_checked
  ·
    have he : 1562275≤256*(1760+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00055Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00055_boundary (b : Nat) (hb : b<32) (hpos : 0<1760+b) (hactive : 256*(1760+b)<1562275) :
    ((if b=0 then rawPart00055Previous else rawPart00055Lookup (b-1))[255]!).singletonWord <
      ((rawPart00055Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1759[255]!).singletonWord<(rawFrame00Block1760[0]!).singletonWord
            have hs : rawFrame00Block1759.size=256 := beq_iff_eq.mp rawFrame00Block1759_size_checked
            have hh := of_decide_eq_true rawFrame00Block1760_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1760[255]!).singletonWord<(rawFrame00Block1761[0]!).singletonWord
            have hs : rawFrame00Block1760.size=256 := beq_iff_eq.mp rawFrame00Block1760_size_checked
            have hh := of_decide_eq_true rawFrame00Block1761_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1761[255]!).singletonWord<(rawFrame00Block1762[0]!).singletonWord
            have hs : rawFrame00Block1761.size=256 := beq_iff_eq.mp rawFrame00Block1761_size_checked
            have hh := of_decide_eq_true rawFrame00Block1762_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1762[255]!).singletonWord<(rawFrame00Block1763[0]!).singletonWord
            have hs : rawFrame00Block1762.size=256 := beq_iff_eq.mp rawFrame00Block1762_size_checked
            have hh := of_decide_eq_true rawFrame00Block1763_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1763[255]!).singletonWord<(rawFrame00Block1764[0]!).singletonWord
            have hs : rawFrame00Block1763.size=256 := beq_iff_eq.mp rawFrame00Block1763_size_checked
            have hh := of_decide_eq_true rawFrame00Block1764_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1764[255]!).singletonWord<(rawFrame00Block1765[0]!).singletonWord
            have hs : rawFrame00Block1764.size=256 := beq_iff_eq.mp rawFrame00Block1764_size_checked
            have hh := of_decide_eq_true rawFrame00Block1765_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1765[255]!).singletonWord<(rawFrame00Block1766[0]!).singletonWord
            have hs : rawFrame00Block1765.size=256 := beq_iff_eq.mp rawFrame00Block1765_size_checked
            have hh := of_decide_eq_true rawFrame00Block1766_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1766[255]!).singletonWord<(rawFrame00Block1767[0]!).singletonWord
            have hs : rawFrame00Block1766.size=256 := beq_iff_eq.mp rawFrame00Block1766_size_checked
            have hh := of_decide_eq_true rawFrame00Block1767_boundary_checked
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
            change (rawFrame00Block1767[255]!).singletonWord<(rawFrame00Block1768[0]!).singletonWord
            have hs : rawFrame00Block1767.size=256 := beq_iff_eq.mp rawFrame00Block1767_size_checked
            have hh := of_decide_eq_true rawFrame00Block1768_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1768[255]!).singletonWord<(rawFrame00Block1769[0]!).singletonWord
            have hs : rawFrame00Block1768.size=256 := beq_iff_eq.mp rawFrame00Block1768_size_checked
            have hh := of_decide_eq_true rawFrame00Block1769_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1769[255]!).singletonWord<(rawFrame00Block1770[0]!).singletonWord
            have hs : rawFrame00Block1769.size=256 := beq_iff_eq.mp rawFrame00Block1769_size_checked
            have hh := of_decide_eq_true rawFrame00Block1770_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1770[255]!).singletonWord<(rawFrame00Block1771[0]!).singletonWord
            have hs : rawFrame00Block1770.size=256 := beq_iff_eq.mp rawFrame00Block1770_size_checked
            have hh := of_decide_eq_true rawFrame00Block1771_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1771[255]!).singletonWord<(rawFrame00Block1772[0]!).singletonWord
            have hs : rawFrame00Block1771.size=256 := beq_iff_eq.mp rawFrame00Block1771_size_checked
            have hh := of_decide_eq_true rawFrame00Block1772_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1772[255]!).singletonWord<(rawFrame00Block1773[0]!).singletonWord
            have hs : rawFrame00Block1772.size=256 := beq_iff_eq.mp rawFrame00Block1772_size_checked
            have hh := of_decide_eq_true rawFrame00Block1773_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1773[255]!).singletonWord<(rawFrame00Block1774[0]!).singletonWord
            have hs : rawFrame00Block1773.size=256 := beq_iff_eq.mp rawFrame00Block1773_size_checked
            have hh := of_decide_eq_true rawFrame00Block1774_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1774[255]!).singletonWord<(rawFrame00Block1775[0]!).singletonWord
            have hs : rawFrame00Block1774.size=256 := beq_iff_eq.mp rawFrame00Block1774_size_checked
            have hh := of_decide_eq_true rawFrame00Block1775_boundary_checked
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
            change (rawFrame00Block1775[255]!).singletonWord<(rawFrame00Block1776[0]!).singletonWord
            have hs : rawFrame00Block1775.size=256 := beq_iff_eq.mp rawFrame00Block1775_size_checked
            have hh := of_decide_eq_true rawFrame00Block1776_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1776[255]!).singletonWord<(rawFrame00Block1777[0]!).singletonWord
            have hs : rawFrame00Block1776.size=256 := beq_iff_eq.mp rawFrame00Block1776_size_checked
            have hh := of_decide_eq_true rawFrame00Block1777_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1777[255]!).singletonWord<(rawFrame00Block1778[0]!).singletonWord
            have hs : rawFrame00Block1777.size=256 := beq_iff_eq.mp rawFrame00Block1777_size_checked
            have hh := of_decide_eq_true rawFrame00Block1778_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1778[255]!).singletonWord<(rawFrame00Block1779[0]!).singletonWord
            have hs : rawFrame00Block1778.size=256 := beq_iff_eq.mp rawFrame00Block1778_size_checked
            have hh := of_decide_eq_true rawFrame00Block1779_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1779[255]!).singletonWord<(rawFrame00Block1780[0]!).singletonWord
            have hs : rawFrame00Block1779.size=256 := beq_iff_eq.mp rawFrame00Block1779_size_checked
            have hh := of_decide_eq_true rawFrame00Block1780_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1780[255]!).singletonWord<(rawFrame00Block1781[0]!).singletonWord
            have hs : rawFrame00Block1780.size=256 := beq_iff_eq.mp rawFrame00Block1780_size_checked
            have hh := of_decide_eq_true rawFrame00Block1781_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1781[255]!).singletonWord<(rawFrame00Block1782[0]!).singletonWord
            have hs : rawFrame00Block1781.size=256 := beq_iff_eq.mp rawFrame00Block1781_size_checked
            have hh := of_decide_eq_true rawFrame00Block1782_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1782[255]!).singletonWord<(rawFrame00Block1783[0]!).singletonWord
            have hs : rawFrame00Block1782.size=256 := beq_iff_eq.mp rawFrame00Block1782_size_checked
            have hh := of_decide_eq_true rawFrame00Block1783_boundary_checked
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
            change (rawFrame00Block1783[255]!).singletonWord<(rawFrame00Block1784[0]!).singletonWord
            have hs : rawFrame00Block1783.size=256 := beq_iff_eq.mp rawFrame00Block1783_size_checked
            have hh := of_decide_eq_true rawFrame00Block1784_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1784[255]!).singletonWord<(rawFrame00Block1785[0]!).singletonWord
            have hs : rawFrame00Block1784.size=256 := beq_iff_eq.mp rawFrame00Block1784_size_checked
            have hh := of_decide_eq_true rawFrame00Block1785_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1785[255]!).singletonWord<(rawFrame00Block1786[0]!).singletonWord
            have hs : rawFrame00Block1785.size=256 := beq_iff_eq.mp rawFrame00Block1785_size_checked
            have hh := of_decide_eq_true rawFrame00Block1786_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1786[255]!).singletonWord<(rawFrame00Block1787[0]!).singletonWord
            have hs : rawFrame00Block1786.size=256 := beq_iff_eq.mp rawFrame00Block1786_size_checked
            have hh := of_decide_eq_true rawFrame00Block1787_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1787[255]!).singletonWord<(rawFrame00Block1788[0]!).singletonWord
            have hs : rawFrame00Block1787.size=256 := beq_iff_eq.mp rawFrame00Block1787_size_checked
            have hh := of_decide_eq_true rawFrame00Block1788_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1788[255]!).singletonWord<(rawFrame00Block1789[0]!).singletonWord
            have hs : rawFrame00Block1788.size=256 := beq_iff_eq.mp rawFrame00Block1788_size_checked
            have hh := of_decide_eq_true rawFrame00Block1789_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1789[255]!).singletonWord<(rawFrame00Block1790[0]!).singletonWord
            have hs : rawFrame00Block1789.size=256 := beq_iff_eq.mp rawFrame00Block1789_size_checked
            have hh := of_decide_eq_true rawFrame00Block1790_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1790[255]!).singletonWord<(rawFrame00Block1791[0]!).singletonWord
            have hs : rawFrame00Block1790.size=256 := beq_iff_eq.mp rawFrame00Block1790_size_checked
            have hh := of_decide_eq_true rawFrame00Block1791_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00055_checked
#print axioms RawPart00055_size
#print axioms RawPart00055_boundary

end TanukiP62.RawSyndromeCover.CertificateData
