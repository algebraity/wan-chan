import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00155Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part155Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part154Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00155_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00155Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4960=true
              exact rawFrame00Block4960_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4961=true
              exact rawFrame00Block4961_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4962=true
              exact rawFrame00Block4962_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4963=true
              exact rawFrame00Block4963_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4964=true
              exact rawFrame00Block4964_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4965=true
              exact rawFrame00Block4965_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4966=true
              exact rawFrame00Block4966_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4967=true
              exact rawFrame00Block4967_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4968=true
              exact rawFrame00Block4968_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4969=true
              exact rawFrame00Block4969_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4970=true
              exact rawFrame00Block4970_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4971=true
              exact rawFrame00Block4971_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4972=true
              exact rawFrame00Block4972_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4973=true
              exact rawFrame00Block4973_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4974=true
              exact rawFrame00Block4974_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4975=true
              exact rawFrame00Block4975_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4976=true
              exact rawFrame00Block4976_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4977=true
              exact rawFrame00Block4977_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4978=true
              exact rawFrame00Block4978_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4979=true
              exact rawFrame00Block4979_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4980=true
              exact rawFrame00Block4980_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4981=true
              exact rawFrame00Block4981_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4982=true
              exact rawFrame00Block4982_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4983=true
              exact rawFrame00Block4983_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4984=true
              exact rawFrame00Block4984_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4985=true
              exact rawFrame00Block4985_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4986=true
              exact rawFrame00Block4986_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4987=true
              exact rawFrame00Block4987_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4988=true
              exact rawFrame00Block4988_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4989=true
              exact rawFrame00Block4989_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4990=true
              exact rawFrame00Block4990_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4991=true
              exact rawFrame00Block4991_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00155Lookup b)=true
    rw [show rawPart00155Lookup b=#[] by simp only [rawPart00155Lookup,if_neg hc]]
    rfl

theorem RawPart00155_size (b : Nat) (hb : b<32) : (rawPart00155Lookup b).size=min 256 (1562275-256*(4960+b)) := by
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
              change rawFrame00Block4960.size=min 256 (1562275-256*(4960+0))
              have he : min 256 (1562275-256*(4960+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4960_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4961.size=min 256 (1562275-256*(4960+1))
              have he : min 256 (1562275-256*(4960+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4961_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4962.size=min 256 (1562275-256*(4960+2))
              have he : min 256 (1562275-256*(4960+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4962_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4963.size=min 256 (1562275-256*(4960+3))
              have he : min 256 (1562275-256*(4960+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4963_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4964.size=min 256 (1562275-256*(4960+4))
              have he : min 256 (1562275-256*(4960+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4964_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4965.size=min 256 (1562275-256*(4960+5))
              have he : min 256 (1562275-256*(4960+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4965_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4966.size=min 256 (1562275-256*(4960+6))
              have he : min 256 (1562275-256*(4960+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4966_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4967.size=min 256 (1562275-256*(4960+7))
              have he : min 256 (1562275-256*(4960+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4967_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4968.size=min 256 (1562275-256*(4960+8))
              have he : min 256 (1562275-256*(4960+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4968_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4969.size=min 256 (1562275-256*(4960+9))
              have he : min 256 (1562275-256*(4960+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4969_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4970.size=min 256 (1562275-256*(4960+10))
              have he : min 256 (1562275-256*(4960+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4970_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4971.size=min 256 (1562275-256*(4960+11))
              have he : min 256 (1562275-256*(4960+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4971_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4972.size=min 256 (1562275-256*(4960+12))
              have he : min 256 (1562275-256*(4960+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4972_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4973.size=min 256 (1562275-256*(4960+13))
              have he : min 256 (1562275-256*(4960+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4973_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4974.size=min 256 (1562275-256*(4960+14))
              have he : min 256 (1562275-256*(4960+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4974_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4975.size=min 256 (1562275-256*(4960+15))
              have he : min 256 (1562275-256*(4960+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4975_size_checked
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
              change rawFrame00Block4976.size=min 256 (1562275-256*(4960+16))
              have he : min 256 (1562275-256*(4960+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4976_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4977.size=min 256 (1562275-256*(4960+17))
              have he : min 256 (1562275-256*(4960+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4977_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4978.size=min 256 (1562275-256*(4960+18))
              have he : min 256 (1562275-256*(4960+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4978_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4979.size=min 256 (1562275-256*(4960+19))
              have he : min 256 (1562275-256*(4960+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4979_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4980.size=min 256 (1562275-256*(4960+20))
              have he : min 256 (1562275-256*(4960+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4980_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4981.size=min 256 (1562275-256*(4960+21))
              have he : min 256 (1562275-256*(4960+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4981_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4982.size=min 256 (1562275-256*(4960+22))
              have he : min 256 (1562275-256*(4960+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4982_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4983.size=min 256 (1562275-256*(4960+23))
              have he : min 256 (1562275-256*(4960+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4983_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4984.size=min 256 (1562275-256*(4960+24))
              have he : min 256 (1562275-256*(4960+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4984_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4985.size=min 256 (1562275-256*(4960+25))
              have he : min 256 (1562275-256*(4960+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4985_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4986.size=min 256 (1562275-256*(4960+26))
              have he : min 256 (1562275-256*(4960+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4986_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4987.size=min 256 (1562275-256*(4960+27))
              have he : min 256 (1562275-256*(4960+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4987_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4988.size=min 256 (1562275-256*(4960+28))
              have he : min 256 (1562275-256*(4960+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4988_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4989.size=min 256 (1562275-256*(4960+29))
              have he : min 256 (1562275-256*(4960+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4989_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4990.size=min 256 (1562275-256*(4960+30))
              have he : min 256 (1562275-256*(4960+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4990_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4991.size=min 256 (1562275-256*(4960+31))
              have he : min 256 (1562275-256*(4960+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4991_size_checked
  ·
    have he : 1562275≤256*(4960+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00155Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00155_boundary (b : Nat) (hb : b<32) (hpos : 0<4960+b) (hactive : 256*(4960+b)<1562275) :
    ((if b=0 then rawPart00155Previous else rawPart00155Lookup (b-1))[255]!).singletonWord <
      ((rawPart00155Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4959[255]!).singletonWord<(rawFrame00Block4960[0]!).singletonWord
            have hs : rawFrame00Block4959.size=256 := beq_iff_eq.mp rawFrame00Block4959_size_checked
            have hh := of_decide_eq_true rawFrame00Block4960_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4960[255]!).singletonWord<(rawFrame00Block4961[0]!).singletonWord
            have hs : rawFrame00Block4960.size=256 := beq_iff_eq.mp rawFrame00Block4960_size_checked
            have hh := of_decide_eq_true rawFrame00Block4961_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4961[255]!).singletonWord<(rawFrame00Block4962[0]!).singletonWord
            have hs : rawFrame00Block4961.size=256 := beq_iff_eq.mp rawFrame00Block4961_size_checked
            have hh := of_decide_eq_true rawFrame00Block4962_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4962[255]!).singletonWord<(rawFrame00Block4963[0]!).singletonWord
            have hs : rawFrame00Block4962.size=256 := beq_iff_eq.mp rawFrame00Block4962_size_checked
            have hh := of_decide_eq_true rawFrame00Block4963_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4963[255]!).singletonWord<(rawFrame00Block4964[0]!).singletonWord
            have hs : rawFrame00Block4963.size=256 := beq_iff_eq.mp rawFrame00Block4963_size_checked
            have hh := of_decide_eq_true rawFrame00Block4964_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4964[255]!).singletonWord<(rawFrame00Block4965[0]!).singletonWord
            have hs : rawFrame00Block4964.size=256 := beq_iff_eq.mp rawFrame00Block4964_size_checked
            have hh := of_decide_eq_true rawFrame00Block4965_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4965[255]!).singletonWord<(rawFrame00Block4966[0]!).singletonWord
            have hs : rawFrame00Block4965.size=256 := beq_iff_eq.mp rawFrame00Block4965_size_checked
            have hh := of_decide_eq_true rawFrame00Block4966_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4966[255]!).singletonWord<(rawFrame00Block4967[0]!).singletonWord
            have hs : rawFrame00Block4966.size=256 := beq_iff_eq.mp rawFrame00Block4966_size_checked
            have hh := of_decide_eq_true rawFrame00Block4967_boundary_checked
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
            change (rawFrame00Block4967[255]!).singletonWord<(rawFrame00Block4968[0]!).singletonWord
            have hs : rawFrame00Block4967.size=256 := beq_iff_eq.mp rawFrame00Block4967_size_checked
            have hh := of_decide_eq_true rawFrame00Block4968_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4968[255]!).singletonWord<(rawFrame00Block4969[0]!).singletonWord
            have hs : rawFrame00Block4968.size=256 := beq_iff_eq.mp rawFrame00Block4968_size_checked
            have hh := of_decide_eq_true rawFrame00Block4969_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4969[255]!).singletonWord<(rawFrame00Block4970[0]!).singletonWord
            have hs : rawFrame00Block4969.size=256 := beq_iff_eq.mp rawFrame00Block4969_size_checked
            have hh := of_decide_eq_true rawFrame00Block4970_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4970[255]!).singletonWord<(rawFrame00Block4971[0]!).singletonWord
            have hs : rawFrame00Block4970.size=256 := beq_iff_eq.mp rawFrame00Block4970_size_checked
            have hh := of_decide_eq_true rawFrame00Block4971_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4971[255]!).singletonWord<(rawFrame00Block4972[0]!).singletonWord
            have hs : rawFrame00Block4971.size=256 := beq_iff_eq.mp rawFrame00Block4971_size_checked
            have hh := of_decide_eq_true rawFrame00Block4972_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4972[255]!).singletonWord<(rawFrame00Block4973[0]!).singletonWord
            have hs : rawFrame00Block4972.size=256 := beq_iff_eq.mp rawFrame00Block4972_size_checked
            have hh := of_decide_eq_true rawFrame00Block4973_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4973[255]!).singletonWord<(rawFrame00Block4974[0]!).singletonWord
            have hs : rawFrame00Block4973.size=256 := beq_iff_eq.mp rawFrame00Block4973_size_checked
            have hh := of_decide_eq_true rawFrame00Block4974_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4974[255]!).singletonWord<(rawFrame00Block4975[0]!).singletonWord
            have hs : rawFrame00Block4974.size=256 := beq_iff_eq.mp rawFrame00Block4974_size_checked
            have hh := of_decide_eq_true rawFrame00Block4975_boundary_checked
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
            change (rawFrame00Block4975[255]!).singletonWord<(rawFrame00Block4976[0]!).singletonWord
            have hs : rawFrame00Block4975.size=256 := beq_iff_eq.mp rawFrame00Block4975_size_checked
            have hh := of_decide_eq_true rawFrame00Block4976_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4976[255]!).singletonWord<(rawFrame00Block4977[0]!).singletonWord
            have hs : rawFrame00Block4976.size=256 := beq_iff_eq.mp rawFrame00Block4976_size_checked
            have hh := of_decide_eq_true rawFrame00Block4977_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4977[255]!).singletonWord<(rawFrame00Block4978[0]!).singletonWord
            have hs : rawFrame00Block4977.size=256 := beq_iff_eq.mp rawFrame00Block4977_size_checked
            have hh := of_decide_eq_true rawFrame00Block4978_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4978[255]!).singletonWord<(rawFrame00Block4979[0]!).singletonWord
            have hs : rawFrame00Block4978.size=256 := beq_iff_eq.mp rawFrame00Block4978_size_checked
            have hh := of_decide_eq_true rawFrame00Block4979_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4979[255]!).singletonWord<(rawFrame00Block4980[0]!).singletonWord
            have hs : rawFrame00Block4979.size=256 := beq_iff_eq.mp rawFrame00Block4979_size_checked
            have hh := of_decide_eq_true rawFrame00Block4980_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4980[255]!).singletonWord<(rawFrame00Block4981[0]!).singletonWord
            have hs : rawFrame00Block4980.size=256 := beq_iff_eq.mp rawFrame00Block4980_size_checked
            have hh := of_decide_eq_true rawFrame00Block4981_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4981[255]!).singletonWord<(rawFrame00Block4982[0]!).singletonWord
            have hs : rawFrame00Block4981.size=256 := beq_iff_eq.mp rawFrame00Block4981_size_checked
            have hh := of_decide_eq_true rawFrame00Block4982_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4982[255]!).singletonWord<(rawFrame00Block4983[0]!).singletonWord
            have hs : rawFrame00Block4982.size=256 := beq_iff_eq.mp rawFrame00Block4982_size_checked
            have hh := of_decide_eq_true rawFrame00Block4983_boundary_checked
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
            change (rawFrame00Block4983[255]!).singletonWord<(rawFrame00Block4984[0]!).singletonWord
            have hs : rawFrame00Block4983.size=256 := beq_iff_eq.mp rawFrame00Block4983_size_checked
            have hh := of_decide_eq_true rawFrame00Block4984_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4984[255]!).singletonWord<(rawFrame00Block4985[0]!).singletonWord
            have hs : rawFrame00Block4984.size=256 := beq_iff_eq.mp rawFrame00Block4984_size_checked
            have hh := of_decide_eq_true rawFrame00Block4985_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4985[255]!).singletonWord<(rawFrame00Block4986[0]!).singletonWord
            have hs : rawFrame00Block4985.size=256 := beq_iff_eq.mp rawFrame00Block4985_size_checked
            have hh := of_decide_eq_true rawFrame00Block4986_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4986[255]!).singletonWord<(rawFrame00Block4987[0]!).singletonWord
            have hs : rawFrame00Block4986.size=256 := beq_iff_eq.mp rawFrame00Block4986_size_checked
            have hh := of_decide_eq_true rawFrame00Block4987_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4987[255]!).singletonWord<(rawFrame00Block4988[0]!).singletonWord
            have hs : rawFrame00Block4987.size=256 := beq_iff_eq.mp rawFrame00Block4987_size_checked
            have hh := of_decide_eq_true rawFrame00Block4988_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4988[255]!).singletonWord<(rawFrame00Block4989[0]!).singletonWord
            have hs : rawFrame00Block4988.size=256 := beq_iff_eq.mp rawFrame00Block4988_size_checked
            have hh := of_decide_eq_true rawFrame00Block4989_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4989[255]!).singletonWord<(rawFrame00Block4990[0]!).singletonWord
            have hs : rawFrame00Block4989.size=256 := beq_iff_eq.mp rawFrame00Block4989_size_checked
            have hh := of_decide_eq_true rawFrame00Block4990_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4990[255]!).singletonWord<(rawFrame00Block4991[0]!).singletonWord
            have hs : rawFrame00Block4990.size=256 := beq_iff_eq.mp rawFrame00Block4990_size_checked
            have hh := of_decide_eq_true rawFrame00Block4991_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00155_checked
#print axioms RawPart00155_size
#print axioms RawPart00155_boundary

end TanukiP62.RawSyndromeCover.CertificateData
