import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00187Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part187Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part186Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00187_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00187Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5984=true
              exact rawFrame00Block5984_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5985=true
              exact rawFrame00Block5985_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5986=true
              exact rawFrame00Block5986_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5987=true
              exact rawFrame00Block5987_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5988=true
              exact rawFrame00Block5988_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5989=true
              exact rawFrame00Block5989_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5990=true
              exact rawFrame00Block5990_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5991=true
              exact rawFrame00Block5991_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5992=true
              exact rawFrame00Block5992_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5993=true
              exact rawFrame00Block5993_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5994=true
              exact rawFrame00Block5994_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5995=true
              exact rawFrame00Block5995_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5996=true
              exact rawFrame00Block5996_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5997=true
              exact rawFrame00Block5997_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5998=true
              exact rawFrame00Block5998_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5999=true
              exact rawFrame00Block5999_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6000=true
              exact rawFrame00Block6000_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6001=true
              exact rawFrame00Block6001_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6002=true
              exact rawFrame00Block6002_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6003=true
              exact rawFrame00Block6003_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6004=true
              exact rawFrame00Block6004_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6005=true
              exact rawFrame00Block6005_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6006=true
              exact rawFrame00Block6006_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6007=true
              exact rawFrame00Block6007_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6008=true
              exact rawFrame00Block6008_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6009=true
              exact rawFrame00Block6009_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6010=true
              exact rawFrame00Block6010_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6011=true
              exact rawFrame00Block6011_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6012=true
              exact rawFrame00Block6012_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6013=true
              exact rawFrame00Block6013_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6014=true
              exact rawFrame00Block6014_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6015=true
              exact rawFrame00Block6015_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00187Lookup b)=true
    rw [show rawPart00187Lookup b=#[] by simp only [rawPart00187Lookup,if_neg hc]]
    rfl

theorem RawPart00187_size (b : Nat) (hb : b<32) : (rawPart00187Lookup b).size=min 256 (1562275-256*(5984+b)) := by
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
              change rawFrame00Block5984.size=min 256 (1562275-256*(5984+0))
              have he : min 256 (1562275-256*(5984+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5984_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5985.size=min 256 (1562275-256*(5984+1))
              have he : min 256 (1562275-256*(5984+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5985_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5986.size=min 256 (1562275-256*(5984+2))
              have he : min 256 (1562275-256*(5984+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5986_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5987.size=min 256 (1562275-256*(5984+3))
              have he : min 256 (1562275-256*(5984+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5987_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5988.size=min 256 (1562275-256*(5984+4))
              have he : min 256 (1562275-256*(5984+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5988_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5989.size=min 256 (1562275-256*(5984+5))
              have he : min 256 (1562275-256*(5984+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5989_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5990.size=min 256 (1562275-256*(5984+6))
              have he : min 256 (1562275-256*(5984+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5990_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5991.size=min 256 (1562275-256*(5984+7))
              have he : min 256 (1562275-256*(5984+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5991_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5992.size=min 256 (1562275-256*(5984+8))
              have he : min 256 (1562275-256*(5984+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5992_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5993.size=min 256 (1562275-256*(5984+9))
              have he : min 256 (1562275-256*(5984+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5993_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5994.size=min 256 (1562275-256*(5984+10))
              have he : min 256 (1562275-256*(5984+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5994_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5995.size=min 256 (1562275-256*(5984+11))
              have he : min 256 (1562275-256*(5984+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5995_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5996.size=min 256 (1562275-256*(5984+12))
              have he : min 256 (1562275-256*(5984+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5996_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5997.size=min 256 (1562275-256*(5984+13))
              have he : min 256 (1562275-256*(5984+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5997_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5998.size=min 256 (1562275-256*(5984+14))
              have he : min 256 (1562275-256*(5984+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5998_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5999.size=min 256 (1562275-256*(5984+15))
              have he : min 256 (1562275-256*(5984+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5999_size_checked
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
              change rawFrame00Block6000.size=min 256 (1562275-256*(5984+16))
              have he : min 256 (1562275-256*(5984+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6000_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block6001.size=min 256 (1562275-256*(5984+17))
              have he : min 256 (1562275-256*(5984+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6001_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block6002.size=min 256 (1562275-256*(5984+18))
              have he : min 256 (1562275-256*(5984+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6002_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block6003.size=min 256 (1562275-256*(5984+19))
              have he : min 256 (1562275-256*(5984+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6003_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block6004.size=min 256 (1562275-256*(5984+20))
              have he : min 256 (1562275-256*(5984+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6004_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block6005.size=min 256 (1562275-256*(5984+21))
              have he : min 256 (1562275-256*(5984+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6005_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block6006.size=min 256 (1562275-256*(5984+22))
              have he : min 256 (1562275-256*(5984+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6006_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block6007.size=min 256 (1562275-256*(5984+23))
              have he : min 256 (1562275-256*(5984+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6007_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block6008.size=min 256 (1562275-256*(5984+24))
              have he : min 256 (1562275-256*(5984+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6008_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block6009.size=min 256 (1562275-256*(5984+25))
              have he : min 256 (1562275-256*(5984+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6009_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block6010.size=min 256 (1562275-256*(5984+26))
              have he : min 256 (1562275-256*(5984+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6010_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block6011.size=min 256 (1562275-256*(5984+27))
              have he : min 256 (1562275-256*(5984+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6011_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block6012.size=min 256 (1562275-256*(5984+28))
              have he : min 256 (1562275-256*(5984+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6012_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block6013.size=min 256 (1562275-256*(5984+29))
              have he : min 256 (1562275-256*(5984+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6013_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block6014.size=min 256 (1562275-256*(5984+30))
              have he : min 256 (1562275-256*(5984+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6014_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block6015.size=min 256 (1562275-256*(5984+31))
              have he : min 256 (1562275-256*(5984+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6015_size_checked
  ·
    have he : 1562275≤256*(5984+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00187Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00187_boundary (b : Nat) (hb : b<32) (hpos : 0<5984+b) (hactive : 256*(5984+b)<1562275) :
    ((if b=0 then rawPart00187Previous else rawPart00187Lookup (b-1))[255]!).singletonWord <
      ((rawPart00187Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5983[255]!).singletonWord<(rawFrame00Block5984[0]!).singletonWord
            have hs : rawFrame00Block5983.size=256 := beq_iff_eq.mp rawFrame00Block5983_size_checked
            have hh := of_decide_eq_true rawFrame00Block5984_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5984[255]!).singletonWord<(rawFrame00Block5985[0]!).singletonWord
            have hs : rawFrame00Block5984.size=256 := beq_iff_eq.mp rawFrame00Block5984_size_checked
            have hh := of_decide_eq_true rawFrame00Block5985_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5985[255]!).singletonWord<(rawFrame00Block5986[0]!).singletonWord
            have hs : rawFrame00Block5985.size=256 := beq_iff_eq.mp rawFrame00Block5985_size_checked
            have hh := of_decide_eq_true rawFrame00Block5986_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5986[255]!).singletonWord<(rawFrame00Block5987[0]!).singletonWord
            have hs : rawFrame00Block5986.size=256 := beq_iff_eq.mp rawFrame00Block5986_size_checked
            have hh := of_decide_eq_true rawFrame00Block5987_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5987[255]!).singletonWord<(rawFrame00Block5988[0]!).singletonWord
            have hs : rawFrame00Block5987.size=256 := beq_iff_eq.mp rawFrame00Block5987_size_checked
            have hh := of_decide_eq_true rawFrame00Block5988_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5988[255]!).singletonWord<(rawFrame00Block5989[0]!).singletonWord
            have hs : rawFrame00Block5988.size=256 := beq_iff_eq.mp rawFrame00Block5988_size_checked
            have hh := of_decide_eq_true rawFrame00Block5989_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5989[255]!).singletonWord<(rawFrame00Block5990[0]!).singletonWord
            have hs : rawFrame00Block5989.size=256 := beq_iff_eq.mp rawFrame00Block5989_size_checked
            have hh := of_decide_eq_true rawFrame00Block5990_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5990[255]!).singletonWord<(rawFrame00Block5991[0]!).singletonWord
            have hs : rawFrame00Block5990.size=256 := beq_iff_eq.mp rawFrame00Block5990_size_checked
            have hh := of_decide_eq_true rawFrame00Block5991_boundary_checked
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
            change (rawFrame00Block5991[255]!).singletonWord<(rawFrame00Block5992[0]!).singletonWord
            have hs : rawFrame00Block5991.size=256 := beq_iff_eq.mp rawFrame00Block5991_size_checked
            have hh := of_decide_eq_true rawFrame00Block5992_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5992[255]!).singletonWord<(rawFrame00Block5993[0]!).singletonWord
            have hs : rawFrame00Block5992.size=256 := beq_iff_eq.mp rawFrame00Block5992_size_checked
            have hh := of_decide_eq_true rawFrame00Block5993_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5993[255]!).singletonWord<(rawFrame00Block5994[0]!).singletonWord
            have hs : rawFrame00Block5993.size=256 := beq_iff_eq.mp rawFrame00Block5993_size_checked
            have hh := of_decide_eq_true rawFrame00Block5994_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5994[255]!).singletonWord<(rawFrame00Block5995[0]!).singletonWord
            have hs : rawFrame00Block5994.size=256 := beq_iff_eq.mp rawFrame00Block5994_size_checked
            have hh := of_decide_eq_true rawFrame00Block5995_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5995[255]!).singletonWord<(rawFrame00Block5996[0]!).singletonWord
            have hs : rawFrame00Block5995.size=256 := beq_iff_eq.mp rawFrame00Block5995_size_checked
            have hh := of_decide_eq_true rawFrame00Block5996_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5996[255]!).singletonWord<(rawFrame00Block5997[0]!).singletonWord
            have hs : rawFrame00Block5996.size=256 := beq_iff_eq.mp rawFrame00Block5996_size_checked
            have hh := of_decide_eq_true rawFrame00Block5997_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5997[255]!).singletonWord<(rawFrame00Block5998[0]!).singletonWord
            have hs : rawFrame00Block5997.size=256 := beq_iff_eq.mp rawFrame00Block5997_size_checked
            have hh := of_decide_eq_true rawFrame00Block5998_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5998[255]!).singletonWord<(rawFrame00Block5999[0]!).singletonWord
            have hs : rawFrame00Block5998.size=256 := beq_iff_eq.mp rawFrame00Block5998_size_checked
            have hh := of_decide_eq_true rawFrame00Block5999_boundary_checked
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
            change (rawFrame00Block5999[255]!).singletonWord<(rawFrame00Block6000[0]!).singletonWord
            have hs : rawFrame00Block5999.size=256 := beq_iff_eq.mp rawFrame00Block5999_size_checked
            have hh := of_decide_eq_true rawFrame00Block6000_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block6000[255]!).singletonWord<(rawFrame00Block6001[0]!).singletonWord
            have hs : rawFrame00Block6000.size=256 := beq_iff_eq.mp rawFrame00Block6000_size_checked
            have hh := of_decide_eq_true rawFrame00Block6001_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block6001[255]!).singletonWord<(rawFrame00Block6002[0]!).singletonWord
            have hs : rawFrame00Block6001.size=256 := beq_iff_eq.mp rawFrame00Block6001_size_checked
            have hh := of_decide_eq_true rawFrame00Block6002_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block6002[255]!).singletonWord<(rawFrame00Block6003[0]!).singletonWord
            have hs : rawFrame00Block6002.size=256 := beq_iff_eq.mp rawFrame00Block6002_size_checked
            have hh := of_decide_eq_true rawFrame00Block6003_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block6003[255]!).singletonWord<(rawFrame00Block6004[0]!).singletonWord
            have hs : rawFrame00Block6003.size=256 := beq_iff_eq.mp rawFrame00Block6003_size_checked
            have hh := of_decide_eq_true rawFrame00Block6004_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block6004[255]!).singletonWord<(rawFrame00Block6005[0]!).singletonWord
            have hs : rawFrame00Block6004.size=256 := beq_iff_eq.mp rawFrame00Block6004_size_checked
            have hh := of_decide_eq_true rawFrame00Block6005_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block6005[255]!).singletonWord<(rawFrame00Block6006[0]!).singletonWord
            have hs : rawFrame00Block6005.size=256 := beq_iff_eq.mp rawFrame00Block6005_size_checked
            have hh := of_decide_eq_true rawFrame00Block6006_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block6006[255]!).singletonWord<(rawFrame00Block6007[0]!).singletonWord
            have hs : rawFrame00Block6006.size=256 := beq_iff_eq.mp rawFrame00Block6006_size_checked
            have hh := of_decide_eq_true rawFrame00Block6007_boundary_checked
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
            change (rawFrame00Block6007[255]!).singletonWord<(rawFrame00Block6008[0]!).singletonWord
            have hs : rawFrame00Block6007.size=256 := beq_iff_eq.mp rawFrame00Block6007_size_checked
            have hh := of_decide_eq_true rawFrame00Block6008_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block6008[255]!).singletonWord<(rawFrame00Block6009[0]!).singletonWord
            have hs : rawFrame00Block6008.size=256 := beq_iff_eq.mp rawFrame00Block6008_size_checked
            have hh := of_decide_eq_true rawFrame00Block6009_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block6009[255]!).singletonWord<(rawFrame00Block6010[0]!).singletonWord
            have hs : rawFrame00Block6009.size=256 := beq_iff_eq.mp rawFrame00Block6009_size_checked
            have hh := of_decide_eq_true rawFrame00Block6010_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block6010[255]!).singletonWord<(rawFrame00Block6011[0]!).singletonWord
            have hs : rawFrame00Block6010.size=256 := beq_iff_eq.mp rawFrame00Block6010_size_checked
            have hh := of_decide_eq_true rawFrame00Block6011_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block6011[255]!).singletonWord<(rawFrame00Block6012[0]!).singletonWord
            have hs : rawFrame00Block6011.size=256 := beq_iff_eq.mp rawFrame00Block6011_size_checked
            have hh := of_decide_eq_true rawFrame00Block6012_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block6012[255]!).singletonWord<(rawFrame00Block6013[0]!).singletonWord
            have hs : rawFrame00Block6012.size=256 := beq_iff_eq.mp rawFrame00Block6012_size_checked
            have hh := of_decide_eq_true rawFrame00Block6013_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block6013[255]!).singletonWord<(rawFrame00Block6014[0]!).singletonWord
            have hs : rawFrame00Block6013.size=256 := beq_iff_eq.mp rawFrame00Block6013_size_checked
            have hh := of_decide_eq_true rawFrame00Block6014_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block6014[255]!).singletonWord<(rawFrame00Block6015[0]!).singletonWord
            have hs : rawFrame00Block6014.size=256 := beq_iff_eq.mp rawFrame00Block6014_size_checked
            have hh := of_decide_eq_true rawFrame00Block6015_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00187_checked
#print axioms RawPart00187_size
#print axioms RawPart00187_boundary

end TanukiP62.RawSyndromeCover.CertificateData
