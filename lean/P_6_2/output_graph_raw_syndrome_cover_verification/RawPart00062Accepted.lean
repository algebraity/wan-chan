import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00062Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part062Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part061Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00062_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00062Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1984=true
              exact rawFrame00Block1984_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1985=true
              exact rawFrame00Block1985_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1986=true
              exact rawFrame00Block1986_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1987=true
              exact rawFrame00Block1987_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1988=true
              exact rawFrame00Block1988_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1989=true
              exact rawFrame00Block1989_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1990=true
              exact rawFrame00Block1990_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1991=true
              exact rawFrame00Block1991_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1992=true
              exact rawFrame00Block1992_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1993=true
              exact rawFrame00Block1993_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1994=true
              exact rawFrame00Block1994_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1995=true
              exact rawFrame00Block1995_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1996=true
              exact rawFrame00Block1996_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1997=true
              exact rawFrame00Block1997_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1998=true
              exact rawFrame00Block1998_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1999=true
              exact rawFrame00Block1999_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2000=true
              exact rawFrame00Block2000_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2001=true
              exact rawFrame00Block2001_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2002=true
              exact rawFrame00Block2002_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2003=true
              exact rawFrame00Block2003_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2004=true
              exact rawFrame00Block2004_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2005=true
              exact rawFrame00Block2005_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2006=true
              exact rawFrame00Block2006_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2007=true
              exact rawFrame00Block2007_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2008=true
              exact rawFrame00Block2008_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2009=true
              exact rawFrame00Block2009_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2010=true
              exact rawFrame00Block2010_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2011=true
              exact rawFrame00Block2011_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2012=true
              exact rawFrame00Block2012_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2013=true
              exact rawFrame00Block2013_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2014=true
              exact rawFrame00Block2014_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2015=true
              exact rawFrame00Block2015_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00062Lookup b)=true
    rw [show rawPart00062Lookup b=#[] by simp only [rawPart00062Lookup,if_neg hc]]
    rfl

theorem RawPart00062_size (b : Nat) (hb : b<32) : (rawPart00062Lookup b).size=min 256 (1562275-256*(1984+b)) := by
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
              change rawFrame00Block1984.size=min 256 (1562275-256*(1984+0))
              have he : min 256 (1562275-256*(1984+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1984_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1985.size=min 256 (1562275-256*(1984+1))
              have he : min 256 (1562275-256*(1984+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1985_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1986.size=min 256 (1562275-256*(1984+2))
              have he : min 256 (1562275-256*(1984+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1986_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1987.size=min 256 (1562275-256*(1984+3))
              have he : min 256 (1562275-256*(1984+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1987_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1988.size=min 256 (1562275-256*(1984+4))
              have he : min 256 (1562275-256*(1984+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1988_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1989.size=min 256 (1562275-256*(1984+5))
              have he : min 256 (1562275-256*(1984+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1989_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1990.size=min 256 (1562275-256*(1984+6))
              have he : min 256 (1562275-256*(1984+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1990_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1991.size=min 256 (1562275-256*(1984+7))
              have he : min 256 (1562275-256*(1984+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1991_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1992.size=min 256 (1562275-256*(1984+8))
              have he : min 256 (1562275-256*(1984+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1992_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1993.size=min 256 (1562275-256*(1984+9))
              have he : min 256 (1562275-256*(1984+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1993_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1994.size=min 256 (1562275-256*(1984+10))
              have he : min 256 (1562275-256*(1984+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1994_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1995.size=min 256 (1562275-256*(1984+11))
              have he : min 256 (1562275-256*(1984+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1995_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1996.size=min 256 (1562275-256*(1984+12))
              have he : min 256 (1562275-256*(1984+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1996_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1997.size=min 256 (1562275-256*(1984+13))
              have he : min 256 (1562275-256*(1984+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1997_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1998.size=min 256 (1562275-256*(1984+14))
              have he : min 256 (1562275-256*(1984+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1998_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1999.size=min 256 (1562275-256*(1984+15))
              have he : min 256 (1562275-256*(1984+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1999_size_checked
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
              change rawFrame00Block2000.size=min 256 (1562275-256*(1984+16))
              have he : min 256 (1562275-256*(1984+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2000_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2001.size=min 256 (1562275-256*(1984+17))
              have he : min 256 (1562275-256*(1984+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2001_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2002.size=min 256 (1562275-256*(1984+18))
              have he : min 256 (1562275-256*(1984+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2002_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2003.size=min 256 (1562275-256*(1984+19))
              have he : min 256 (1562275-256*(1984+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2003_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2004.size=min 256 (1562275-256*(1984+20))
              have he : min 256 (1562275-256*(1984+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2004_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2005.size=min 256 (1562275-256*(1984+21))
              have he : min 256 (1562275-256*(1984+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2005_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2006.size=min 256 (1562275-256*(1984+22))
              have he : min 256 (1562275-256*(1984+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2006_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2007.size=min 256 (1562275-256*(1984+23))
              have he : min 256 (1562275-256*(1984+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2007_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2008.size=min 256 (1562275-256*(1984+24))
              have he : min 256 (1562275-256*(1984+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2008_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2009.size=min 256 (1562275-256*(1984+25))
              have he : min 256 (1562275-256*(1984+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2009_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2010.size=min 256 (1562275-256*(1984+26))
              have he : min 256 (1562275-256*(1984+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2010_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2011.size=min 256 (1562275-256*(1984+27))
              have he : min 256 (1562275-256*(1984+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2011_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2012.size=min 256 (1562275-256*(1984+28))
              have he : min 256 (1562275-256*(1984+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2012_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2013.size=min 256 (1562275-256*(1984+29))
              have he : min 256 (1562275-256*(1984+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2013_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2014.size=min 256 (1562275-256*(1984+30))
              have he : min 256 (1562275-256*(1984+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2014_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2015.size=min 256 (1562275-256*(1984+31))
              have he : min 256 (1562275-256*(1984+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2015_size_checked
  ·
    have he : 1562275≤256*(1984+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00062Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00062_boundary (b : Nat) (hb : b<32) (hpos : 0<1984+b) (hactive : 256*(1984+b)<1562275) :
    ((if b=0 then rawPart00062Previous else rawPart00062Lookup (b-1))[255]!).singletonWord <
      ((rawPart00062Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1983[255]!).singletonWord<(rawFrame00Block1984[0]!).singletonWord
            have hs : rawFrame00Block1983.size=256 := beq_iff_eq.mp rawFrame00Block1983_size_checked
            have hh := of_decide_eq_true rawFrame00Block1984_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1984[255]!).singletonWord<(rawFrame00Block1985[0]!).singletonWord
            have hs : rawFrame00Block1984.size=256 := beq_iff_eq.mp rawFrame00Block1984_size_checked
            have hh := of_decide_eq_true rawFrame00Block1985_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1985[255]!).singletonWord<(rawFrame00Block1986[0]!).singletonWord
            have hs : rawFrame00Block1985.size=256 := beq_iff_eq.mp rawFrame00Block1985_size_checked
            have hh := of_decide_eq_true rawFrame00Block1986_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1986[255]!).singletonWord<(rawFrame00Block1987[0]!).singletonWord
            have hs : rawFrame00Block1986.size=256 := beq_iff_eq.mp rawFrame00Block1986_size_checked
            have hh := of_decide_eq_true rawFrame00Block1987_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1987[255]!).singletonWord<(rawFrame00Block1988[0]!).singletonWord
            have hs : rawFrame00Block1987.size=256 := beq_iff_eq.mp rawFrame00Block1987_size_checked
            have hh := of_decide_eq_true rawFrame00Block1988_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1988[255]!).singletonWord<(rawFrame00Block1989[0]!).singletonWord
            have hs : rawFrame00Block1988.size=256 := beq_iff_eq.mp rawFrame00Block1988_size_checked
            have hh := of_decide_eq_true rawFrame00Block1989_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1989[255]!).singletonWord<(rawFrame00Block1990[0]!).singletonWord
            have hs : rawFrame00Block1989.size=256 := beq_iff_eq.mp rawFrame00Block1989_size_checked
            have hh := of_decide_eq_true rawFrame00Block1990_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1990[255]!).singletonWord<(rawFrame00Block1991[0]!).singletonWord
            have hs : rawFrame00Block1990.size=256 := beq_iff_eq.mp rawFrame00Block1990_size_checked
            have hh := of_decide_eq_true rawFrame00Block1991_boundary_checked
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
            change (rawFrame00Block1991[255]!).singletonWord<(rawFrame00Block1992[0]!).singletonWord
            have hs : rawFrame00Block1991.size=256 := beq_iff_eq.mp rawFrame00Block1991_size_checked
            have hh := of_decide_eq_true rawFrame00Block1992_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1992[255]!).singletonWord<(rawFrame00Block1993[0]!).singletonWord
            have hs : rawFrame00Block1992.size=256 := beq_iff_eq.mp rawFrame00Block1992_size_checked
            have hh := of_decide_eq_true rawFrame00Block1993_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1993[255]!).singletonWord<(rawFrame00Block1994[0]!).singletonWord
            have hs : rawFrame00Block1993.size=256 := beq_iff_eq.mp rawFrame00Block1993_size_checked
            have hh := of_decide_eq_true rawFrame00Block1994_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1994[255]!).singletonWord<(rawFrame00Block1995[0]!).singletonWord
            have hs : rawFrame00Block1994.size=256 := beq_iff_eq.mp rawFrame00Block1994_size_checked
            have hh := of_decide_eq_true rawFrame00Block1995_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1995[255]!).singletonWord<(rawFrame00Block1996[0]!).singletonWord
            have hs : rawFrame00Block1995.size=256 := beq_iff_eq.mp rawFrame00Block1995_size_checked
            have hh := of_decide_eq_true rawFrame00Block1996_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1996[255]!).singletonWord<(rawFrame00Block1997[0]!).singletonWord
            have hs : rawFrame00Block1996.size=256 := beq_iff_eq.mp rawFrame00Block1996_size_checked
            have hh := of_decide_eq_true rawFrame00Block1997_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1997[255]!).singletonWord<(rawFrame00Block1998[0]!).singletonWord
            have hs : rawFrame00Block1997.size=256 := beq_iff_eq.mp rawFrame00Block1997_size_checked
            have hh := of_decide_eq_true rawFrame00Block1998_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1998[255]!).singletonWord<(rawFrame00Block1999[0]!).singletonWord
            have hs : rawFrame00Block1998.size=256 := beq_iff_eq.mp rawFrame00Block1998_size_checked
            have hh := of_decide_eq_true rawFrame00Block1999_boundary_checked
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
            change (rawFrame00Block1999[255]!).singletonWord<(rawFrame00Block2000[0]!).singletonWord
            have hs : rawFrame00Block1999.size=256 := beq_iff_eq.mp rawFrame00Block1999_size_checked
            have hh := of_decide_eq_true rawFrame00Block2000_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2000[255]!).singletonWord<(rawFrame00Block2001[0]!).singletonWord
            have hs : rawFrame00Block2000.size=256 := beq_iff_eq.mp rawFrame00Block2000_size_checked
            have hh := of_decide_eq_true rawFrame00Block2001_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2001[255]!).singletonWord<(rawFrame00Block2002[0]!).singletonWord
            have hs : rawFrame00Block2001.size=256 := beq_iff_eq.mp rawFrame00Block2001_size_checked
            have hh := of_decide_eq_true rawFrame00Block2002_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2002[255]!).singletonWord<(rawFrame00Block2003[0]!).singletonWord
            have hs : rawFrame00Block2002.size=256 := beq_iff_eq.mp rawFrame00Block2002_size_checked
            have hh := of_decide_eq_true rawFrame00Block2003_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2003[255]!).singletonWord<(rawFrame00Block2004[0]!).singletonWord
            have hs : rawFrame00Block2003.size=256 := beq_iff_eq.mp rawFrame00Block2003_size_checked
            have hh := of_decide_eq_true rawFrame00Block2004_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2004[255]!).singletonWord<(rawFrame00Block2005[0]!).singletonWord
            have hs : rawFrame00Block2004.size=256 := beq_iff_eq.mp rawFrame00Block2004_size_checked
            have hh := of_decide_eq_true rawFrame00Block2005_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2005[255]!).singletonWord<(rawFrame00Block2006[0]!).singletonWord
            have hs : rawFrame00Block2005.size=256 := beq_iff_eq.mp rawFrame00Block2005_size_checked
            have hh := of_decide_eq_true rawFrame00Block2006_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2006[255]!).singletonWord<(rawFrame00Block2007[0]!).singletonWord
            have hs : rawFrame00Block2006.size=256 := beq_iff_eq.mp rawFrame00Block2006_size_checked
            have hh := of_decide_eq_true rawFrame00Block2007_boundary_checked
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
            change (rawFrame00Block2007[255]!).singletonWord<(rawFrame00Block2008[0]!).singletonWord
            have hs : rawFrame00Block2007.size=256 := beq_iff_eq.mp rawFrame00Block2007_size_checked
            have hh := of_decide_eq_true rawFrame00Block2008_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2008[255]!).singletonWord<(rawFrame00Block2009[0]!).singletonWord
            have hs : rawFrame00Block2008.size=256 := beq_iff_eq.mp rawFrame00Block2008_size_checked
            have hh := of_decide_eq_true rawFrame00Block2009_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2009[255]!).singletonWord<(rawFrame00Block2010[0]!).singletonWord
            have hs : rawFrame00Block2009.size=256 := beq_iff_eq.mp rawFrame00Block2009_size_checked
            have hh := of_decide_eq_true rawFrame00Block2010_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2010[255]!).singletonWord<(rawFrame00Block2011[0]!).singletonWord
            have hs : rawFrame00Block2010.size=256 := beq_iff_eq.mp rawFrame00Block2010_size_checked
            have hh := of_decide_eq_true rawFrame00Block2011_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2011[255]!).singletonWord<(rawFrame00Block2012[0]!).singletonWord
            have hs : rawFrame00Block2011.size=256 := beq_iff_eq.mp rawFrame00Block2011_size_checked
            have hh := of_decide_eq_true rawFrame00Block2012_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2012[255]!).singletonWord<(rawFrame00Block2013[0]!).singletonWord
            have hs : rawFrame00Block2012.size=256 := beq_iff_eq.mp rawFrame00Block2012_size_checked
            have hh := of_decide_eq_true rawFrame00Block2013_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2013[255]!).singletonWord<(rawFrame00Block2014[0]!).singletonWord
            have hs : rawFrame00Block2013.size=256 := beq_iff_eq.mp rawFrame00Block2013_size_checked
            have hh := of_decide_eq_true rawFrame00Block2014_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2014[255]!).singletonWord<(rawFrame00Block2015[0]!).singletonWord
            have hs : rawFrame00Block2014.size=256 := beq_iff_eq.mp rawFrame00Block2014_size_checked
            have hh := of_decide_eq_true rawFrame00Block2015_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00062_checked
#print axioms RawPart00062_size
#print axioms RawPart00062_boundary

end TanukiP62.RawSyndromeCover.CertificateData
