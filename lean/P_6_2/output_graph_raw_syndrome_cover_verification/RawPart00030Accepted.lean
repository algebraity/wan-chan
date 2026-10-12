import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00030Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part030Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part029Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00030_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00030Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0960=true
              exact rawFrame00Block0960_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0961=true
              exact rawFrame00Block0961_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0962=true
              exact rawFrame00Block0962_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0963=true
              exact rawFrame00Block0963_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0964=true
              exact rawFrame00Block0964_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0965=true
              exact rawFrame00Block0965_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0966=true
              exact rawFrame00Block0966_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0967=true
              exact rawFrame00Block0967_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0968=true
              exact rawFrame00Block0968_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0969=true
              exact rawFrame00Block0969_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0970=true
              exact rawFrame00Block0970_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0971=true
              exact rawFrame00Block0971_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0972=true
              exact rawFrame00Block0972_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0973=true
              exact rawFrame00Block0973_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0974=true
              exact rawFrame00Block0974_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0975=true
              exact rawFrame00Block0975_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0976=true
              exact rawFrame00Block0976_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0977=true
              exact rawFrame00Block0977_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0978=true
              exact rawFrame00Block0978_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0979=true
              exact rawFrame00Block0979_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0980=true
              exact rawFrame00Block0980_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0981=true
              exact rawFrame00Block0981_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0982=true
              exact rawFrame00Block0982_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0983=true
              exact rawFrame00Block0983_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0984=true
              exact rawFrame00Block0984_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0985=true
              exact rawFrame00Block0985_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0986=true
              exact rawFrame00Block0986_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0987=true
              exact rawFrame00Block0987_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0988=true
              exact rawFrame00Block0988_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0989=true
              exact rawFrame00Block0989_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0990=true
              exact rawFrame00Block0990_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0991=true
              exact rawFrame00Block0991_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00030Lookup b)=true
    rw [show rawPart00030Lookup b=#[] by simp only [rawPart00030Lookup,if_neg hc]]
    rfl

theorem RawPart00030_size (b : Nat) (hb : b<32) : (rawPart00030Lookup b).size=min 256 (1562275-256*(960+b)) := by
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
              change rawFrame00Block0960.size=min 256 (1562275-256*(960+0))
              have he : min 256 (1562275-256*(960+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0960_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0961.size=min 256 (1562275-256*(960+1))
              have he : min 256 (1562275-256*(960+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0961_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0962.size=min 256 (1562275-256*(960+2))
              have he : min 256 (1562275-256*(960+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0962_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0963.size=min 256 (1562275-256*(960+3))
              have he : min 256 (1562275-256*(960+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0963_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0964.size=min 256 (1562275-256*(960+4))
              have he : min 256 (1562275-256*(960+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0964_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0965.size=min 256 (1562275-256*(960+5))
              have he : min 256 (1562275-256*(960+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0965_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0966.size=min 256 (1562275-256*(960+6))
              have he : min 256 (1562275-256*(960+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0966_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0967.size=min 256 (1562275-256*(960+7))
              have he : min 256 (1562275-256*(960+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0967_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0968.size=min 256 (1562275-256*(960+8))
              have he : min 256 (1562275-256*(960+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0968_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0969.size=min 256 (1562275-256*(960+9))
              have he : min 256 (1562275-256*(960+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0969_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0970.size=min 256 (1562275-256*(960+10))
              have he : min 256 (1562275-256*(960+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0970_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0971.size=min 256 (1562275-256*(960+11))
              have he : min 256 (1562275-256*(960+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0971_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0972.size=min 256 (1562275-256*(960+12))
              have he : min 256 (1562275-256*(960+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0972_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0973.size=min 256 (1562275-256*(960+13))
              have he : min 256 (1562275-256*(960+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0973_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0974.size=min 256 (1562275-256*(960+14))
              have he : min 256 (1562275-256*(960+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0974_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0975.size=min 256 (1562275-256*(960+15))
              have he : min 256 (1562275-256*(960+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0975_size_checked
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
              change rawFrame00Block0976.size=min 256 (1562275-256*(960+16))
              have he : min 256 (1562275-256*(960+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0976_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0977.size=min 256 (1562275-256*(960+17))
              have he : min 256 (1562275-256*(960+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0977_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0978.size=min 256 (1562275-256*(960+18))
              have he : min 256 (1562275-256*(960+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0978_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0979.size=min 256 (1562275-256*(960+19))
              have he : min 256 (1562275-256*(960+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0979_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0980.size=min 256 (1562275-256*(960+20))
              have he : min 256 (1562275-256*(960+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0980_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0981.size=min 256 (1562275-256*(960+21))
              have he : min 256 (1562275-256*(960+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0981_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0982.size=min 256 (1562275-256*(960+22))
              have he : min 256 (1562275-256*(960+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0982_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0983.size=min 256 (1562275-256*(960+23))
              have he : min 256 (1562275-256*(960+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0983_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0984.size=min 256 (1562275-256*(960+24))
              have he : min 256 (1562275-256*(960+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0984_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0985.size=min 256 (1562275-256*(960+25))
              have he : min 256 (1562275-256*(960+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0985_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0986.size=min 256 (1562275-256*(960+26))
              have he : min 256 (1562275-256*(960+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0986_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0987.size=min 256 (1562275-256*(960+27))
              have he : min 256 (1562275-256*(960+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0987_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0988.size=min 256 (1562275-256*(960+28))
              have he : min 256 (1562275-256*(960+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0988_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0989.size=min 256 (1562275-256*(960+29))
              have he : min 256 (1562275-256*(960+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0989_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0990.size=min 256 (1562275-256*(960+30))
              have he : min 256 (1562275-256*(960+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0990_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0991.size=min 256 (1562275-256*(960+31))
              have he : min 256 (1562275-256*(960+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0991_size_checked
  ·
    have he : 1562275≤256*(960+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00030Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00030_boundary (b : Nat) (hb : b<32) (hpos : 0<960+b) (hactive : 256*(960+b)<1562275) :
    ((if b=0 then rawPart00030Previous else rawPart00030Lookup (b-1))[255]!).singletonWord <
      ((rawPart00030Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0959[255]!).singletonWord<(rawFrame00Block0960[0]!).singletonWord
            have hs : rawFrame00Block0959.size=256 := beq_iff_eq.mp rawFrame00Block0959_size_checked
            have hh := of_decide_eq_true rawFrame00Block0960_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0960[255]!).singletonWord<(rawFrame00Block0961[0]!).singletonWord
            have hs : rawFrame00Block0960.size=256 := beq_iff_eq.mp rawFrame00Block0960_size_checked
            have hh := of_decide_eq_true rawFrame00Block0961_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0961[255]!).singletonWord<(rawFrame00Block0962[0]!).singletonWord
            have hs : rawFrame00Block0961.size=256 := beq_iff_eq.mp rawFrame00Block0961_size_checked
            have hh := of_decide_eq_true rawFrame00Block0962_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0962[255]!).singletonWord<(rawFrame00Block0963[0]!).singletonWord
            have hs : rawFrame00Block0962.size=256 := beq_iff_eq.mp rawFrame00Block0962_size_checked
            have hh := of_decide_eq_true rawFrame00Block0963_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0963[255]!).singletonWord<(rawFrame00Block0964[0]!).singletonWord
            have hs : rawFrame00Block0963.size=256 := beq_iff_eq.mp rawFrame00Block0963_size_checked
            have hh := of_decide_eq_true rawFrame00Block0964_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0964[255]!).singletonWord<(rawFrame00Block0965[0]!).singletonWord
            have hs : rawFrame00Block0964.size=256 := beq_iff_eq.mp rawFrame00Block0964_size_checked
            have hh := of_decide_eq_true rawFrame00Block0965_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0965[255]!).singletonWord<(rawFrame00Block0966[0]!).singletonWord
            have hs : rawFrame00Block0965.size=256 := beq_iff_eq.mp rawFrame00Block0965_size_checked
            have hh := of_decide_eq_true rawFrame00Block0966_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0966[255]!).singletonWord<(rawFrame00Block0967[0]!).singletonWord
            have hs : rawFrame00Block0966.size=256 := beq_iff_eq.mp rawFrame00Block0966_size_checked
            have hh := of_decide_eq_true rawFrame00Block0967_boundary_checked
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
            change (rawFrame00Block0967[255]!).singletonWord<(rawFrame00Block0968[0]!).singletonWord
            have hs : rawFrame00Block0967.size=256 := beq_iff_eq.mp rawFrame00Block0967_size_checked
            have hh := of_decide_eq_true rawFrame00Block0968_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0968[255]!).singletonWord<(rawFrame00Block0969[0]!).singletonWord
            have hs : rawFrame00Block0968.size=256 := beq_iff_eq.mp rawFrame00Block0968_size_checked
            have hh := of_decide_eq_true rawFrame00Block0969_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0969[255]!).singletonWord<(rawFrame00Block0970[0]!).singletonWord
            have hs : rawFrame00Block0969.size=256 := beq_iff_eq.mp rawFrame00Block0969_size_checked
            have hh := of_decide_eq_true rawFrame00Block0970_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0970[255]!).singletonWord<(rawFrame00Block0971[0]!).singletonWord
            have hs : rawFrame00Block0970.size=256 := beq_iff_eq.mp rawFrame00Block0970_size_checked
            have hh := of_decide_eq_true rawFrame00Block0971_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0971[255]!).singletonWord<(rawFrame00Block0972[0]!).singletonWord
            have hs : rawFrame00Block0971.size=256 := beq_iff_eq.mp rawFrame00Block0971_size_checked
            have hh := of_decide_eq_true rawFrame00Block0972_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0972[255]!).singletonWord<(rawFrame00Block0973[0]!).singletonWord
            have hs : rawFrame00Block0972.size=256 := beq_iff_eq.mp rawFrame00Block0972_size_checked
            have hh := of_decide_eq_true rawFrame00Block0973_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0973[255]!).singletonWord<(rawFrame00Block0974[0]!).singletonWord
            have hs : rawFrame00Block0973.size=256 := beq_iff_eq.mp rawFrame00Block0973_size_checked
            have hh := of_decide_eq_true rawFrame00Block0974_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0974[255]!).singletonWord<(rawFrame00Block0975[0]!).singletonWord
            have hs : rawFrame00Block0974.size=256 := beq_iff_eq.mp rawFrame00Block0974_size_checked
            have hh := of_decide_eq_true rawFrame00Block0975_boundary_checked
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
            change (rawFrame00Block0975[255]!).singletonWord<(rawFrame00Block0976[0]!).singletonWord
            have hs : rawFrame00Block0975.size=256 := beq_iff_eq.mp rawFrame00Block0975_size_checked
            have hh := of_decide_eq_true rawFrame00Block0976_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0976[255]!).singletonWord<(rawFrame00Block0977[0]!).singletonWord
            have hs : rawFrame00Block0976.size=256 := beq_iff_eq.mp rawFrame00Block0976_size_checked
            have hh := of_decide_eq_true rawFrame00Block0977_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0977[255]!).singletonWord<(rawFrame00Block0978[0]!).singletonWord
            have hs : rawFrame00Block0977.size=256 := beq_iff_eq.mp rawFrame00Block0977_size_checked
            have hh := of_decide_eq_true rawFrame00Block0978_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0978[255]!).singletonWord<(rawFrame00Block0979[0]!).singletonWord
            have hs : rawFrame00Block0978.size=256 := beq_iff_eq.mp rawFrame00Block0978_size_checked
            have hh := of_decide_eq_true rawFrame00Block0979_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0979[255]!).singletonWord<(rawFrame00Block0980[0]!).singletonWord
            have hs : rawFrame00Block0979.size=256 := beq_iff_eq.mp rawFrame00Block0979_size_checked
            have hh := of_decide_eq_true rawFrame00Block0980_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0980[255]!).singletonWord<(rawFrame00Block0981[0]!).singletonWord
            have hs : rawFrame00Block0980.size=256 := beq_iff_eq.mp rawFrame00Block0980_size_checked
            have hh := of_decide_eq_true rawFrame00Block0981_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0981[255]!).singletonWord<(rawFrame00Block0982[0]!).singletonWord
            have hs : rawFrame00Block0981.size=256 := beq_iff_eq.mp rawFrame00Block0981_size_checked
            have hh := of_decide_eq_true rawFrame00Block0982_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0982[255]!).singletonWord<(rawFrame00Block0983[0]!).singletonWord
            have hs : rawFrame00Block0982.size=256 := beq_iff_eq.mp rawFrame00Block0982_size_checked
            have hh := of_decide_eq_true rawFrame00Block0983_boundary_checked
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
            change (rawFrame00Block0983[255]!).singletonWord<(rawFrame00Block0984[0]!).singletonWord
            have hs : rawFrame00Block0983.size=256 := beq_iff_eq.mp rawFrame00Block0983_size_checked
            have hh := of_decide_eq_true rawFrame00Block0984_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0984[255]!).singletonWord<(rawFrame00Block0985[0]!).singletonWord
            have hs : rawFrame00Block0984.size=256 := beq_iff_eq.mp rawFrame00Block0984_size_checked
            have hh := of_decide_eq_true rawFrame00Block0985_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0985[255]!).singletonWord<(rawFrame00Block0986[0]!).singletonWord
            have hs : rawFrame00Block0985.size=256 := beq_iff_eq.mp rawFrame00Block0985_size_checked
            have hh := of_decide_eq_true rawFrame00Block0986_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0986[255]!).singletonWord<(rawFrame00Block0987[0]!).singletonWord
            have hs : rawFrame00Block0986.size=256 := beq_iff_eq.mp rawFrame00Block0986_size_checked
            have hh := of_decide_eq_true rawFrame00Block0987_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0987[255]!).singletonWord<(rawFrame00Block0988[0]!).singletonWord
            have hs : rawFrame00Block0987.size=256 := beq_iff_eq.mp rawFrame00Block0987_size_checked
            have hh := of_decide_eq_true rawFrame00Block0988_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0988[255]!).singletonWord<(rawFrame00Block0989[0]!).singletonWord
            have hs : rawFrame00Block0988.size=256 := beq_iff_eq.mp rawFrame00Block0988_size_checked
            have hh := of_decide_eq_true rawFrame00Block0989_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0989[255]!).singletonWord<(rawFrame00Block0990[0]!).singletonWord
            have hs : rawFrame00Block0989.size=256 := beq_iff_eq.mp rawFrame00Block0989_size_checked
            have hh := of_decide_eq_true rawFrame00Block0990_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0990[255]!).singletonWord<(rawFrame00Block0991[0]!).singletonWord
            have hs : rawFrame00Block0990.size=256 := beq_iff_eq.mp rawFrame00Block0990_size_checked
            have hh := of_decide_eq_true rawFrame00Block0991_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00030_checked
#print axioms RawPart00030_size
#print axioms RawPart00030_boundary

end TanukiP62.RawSyndromeCover.CertificateData
