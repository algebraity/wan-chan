import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00124Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part124Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part123Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00124_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00124Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3968=true
              exact rawFrame00Block3968_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3969=true
              exact rawFrame00Block3969_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3970=true
              exact rawFrame00Block3970_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3971=true
              exact rawFrame00Block3971_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3972=true
              exact rawFrame00Block3972_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3973=true
              exact rawFrame00Block3973_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3974=true
              exact rawFrame00Block3974_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3975=true
              exact rawFrame00Block3975_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3976=true
              exact rawFrame00Block3976_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3977=true
              exact rawFrame00Block3977_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3978=true
              exact rawFrame00Block3978_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3979=true
              exact rawFrame00Block3979_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3980=true
              exact rawFrame00Block3980_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3981=true
              exact rawFrame00Block3981_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3982=true
              exact rawFrame00Block3982_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3983=true
              exact rawFrame00Block3983_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3984=true
              exact rawFrame00Block3984_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3985=true
              exact rawFrame00Block3985_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3986=true
              exact rawFrame00Block3986_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3987=true
              exact rawFrame00Block3987_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3988=true
              exact rawFrame00Block3988_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3989=true
              exact rawFrame00Block3989_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3990=true
              exact rawFrame00Block3990_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3991=true
              exact rawFrame00Block3991_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3992=true
              exact rawFrame00Block3992_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3993=true
              exact rawFrame00Block3993_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3994=true
              exact rawFrame00Block3994_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3995=true
              exact rawFrame00Block3995_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3996=true
              exact rawFrame00Block3996_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3997=true
              exact rawFrame00Block3997_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3998=true
              exact rawFrame00Block3998_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3999=true
              exact rawFrame00Block3999_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00124Lookup b)=true
    rw [show rawPart00124Lookup b=#[] by simp only [rawPart00124Lookup,if_neg hc]]
    rfl

theorem RawPart00124_size (b : Nat) (hb : b<32) : (rawPart00124Lookup b).size=min 256 (1562275-256*(3968+b)) := by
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
              change rawFrame00Block3968.size=min 256 (1562275-256*(3968+0))
              have he : min 256 (1562275-256*(3968+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3968_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3969.size=min 256 (1562275-256*(3968+1))
              have he : min 256 (1562275-256*(3968+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3969_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3970.size=min 256 (1562275-256*(3968+2))
              have he : min 256 (1562275-256*(3968+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3970_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3971.size=min 256 (1562275-256*(3968+3))
              have he : min 256 (1562275-256*(3968+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3971_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3972.size=min 256 (1562275-256*(3968+4))
              have he : min 256 (1562275-256*(3968+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3972_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3973.size=min 256 (1562275-256*(3968+5))
              have he : min 256 (1562275-256*(3968+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3973_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3974.size=min 256 (1562275-256*(3968+6))
              have he : min 256 (1562275-256*(3968+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3974_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3975.size=min 256 (1562275-256*(3968+7))
              have he : min 256 (1562275-256*(3968+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3975_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3976.size=min 256 (1562275-256*(3968+8))
              have he : min 256 (1562275-256*(3968+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3976_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3977.size=min 256 (1562275-256*(3968+9))
              have he : min 256 (1562275-256*(3968+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3977_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3978.size=min 256 (1562275-256*(3968+10))
              have he : min 256 (1562275-256*(3968+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3978_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3979.size=min 256 (1562275-256*(3968+11))
              have he : min 256 (1562275-256*(3968+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3979_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3980.size=min 256 (1562275-256*(3968+12))
              have he : min 256 (1562275-256*(3968+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3980_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3981.size=min 256 (1562275-256*(3968+13))
              have he : min 256 (1562275-256*(3968+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3981_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3982.size=min 256 (1562275-256*(3968+14))
              have he : min 256 (1562275-256*(3968+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3982_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3983.size=min 256 (1562275-256*(3968+15))
              have he : min 256 (1562275-256*(3968+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3983_size_checked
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
              change rawFrame00Block3984.size=min 256 (1562275-256*(3968+16))
              have he : min 256 (1562275-256*(3968+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3984_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3985.size=min 256 (1562275-256*(3968+17))
              have he : min 256 (1562275-256*(3968+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3985_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3986.size=min 256 (1562275-256*(3968+18))
              have he : min 256 (1562275-256*(3968+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3986_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3987.size=min 256 (1562275-256*(3968+19))
              have he : min 256 (1562275-256*(3968+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3987_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3988.size=min 256 (1562275-256*(3968+20))
              have he : min 256 (1562275-256*(3968+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3988_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3989.size=min 256 (1562275-256*(3968+21))
              have he : min 256 (1562275-256*(3968+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3989_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3990.size=min 256 (1562275-256*(3968+22))
              have he : min 256 (1562275-256*(3968+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3990_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3991.size=min 256 (1562275-256*(3968+23))
              have he : min 256 (1562275-256*(3968+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3991_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3992.size=min 256 (1562275-256*(3968+24))
              have he : min 256 (1562275-256*(3968+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3992_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3993.size=min 256 (1562275-256*(3968+25))
              have he : min 256 (1562275-256*(3968+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3993_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3994.size=min 256 (1562275-256*(3968+26))
              have he : min 256 (1562275-256*(3968+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3994_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3995.size=min 256 (1562275-256*(3968+27))
              have he : min 256 (1562275-256*(3968+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3995_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3996.size=min 256 (1562275-256*(3968+28))
              have he : min 256 (1562275-256*(3968+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3996_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3997.size=min 256 (1562275-256*(3968+29))
              have he : min 256 (1562275-256*(3968+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3997_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3998.size=min 256 (1562275-256*(3968+30))
              have he : min 256 (1562275-256*(3968+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3998_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3999.size=min 256 (1562275-256*(3968+31))
              have he : min 256 (1562275-256*(3968+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3999_size_checked
  ·
    have he : 1562275≤256*(3968+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00124Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00124_boundary (b : Nat) (hb : b<32) (hpos : 0<3968+b) (hactive : 256*(3968+b)<1562275) :
    ((if b=0 then rawPart00124Previous else rawPart00124Lookup (b-1))[255]!).singletonWord <
      ((rawPart00124Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3967[255]!).singletonWord<(rawFrame00Block3968[0]!).singletonWord
            have hs : rawFrame00Block3967.size=256 := beq_iff_eq.mp rawFrame00Block3967_size_checked
            have hh := of_decide_eq_true rawFrame00Block3968_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3968[255]!).singletonWord<(rawFrame00Block3969[0]!).singletonWord
            have hs : rawFrame00Block3968.size=256 := beq_iff_eq.mp rawFrame00Block3968_size_checked
            have hh := of_decide_eq_true rawFrame00Block3969_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3969[255]!).singletonWord<(rawFrame00Block3970[0]!).singletonWord
            have hs : rawFrame00Block3969.size=256 := beq_iff_eq.mp rawFrame00Block3969_size_checked
            have hh := of_decide_eq_true rawFrame00Block3970_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3970[255]!).singletonWord<(rawFrame00Block3971[0]!).singletonWord
            have hs : rawFrame00Block3970.size=256 := beq_iff_eq.mp rawFrame00Block3970_size_checked
            have hh := of_decide_eq_true rawFrame00Block3971_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3971[255]!).singletonWord<(rawFrame00Block3972[0]!).singletonWord
            have hs : rawFrame00Block3971.size=256 := beq_iff_eq.mp rawFrame00Block3971_size_checked
            have hh := of_decide_eq_true rawFrame00Block3972_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3972[255]!).singletonWord<(rawFrame00Block3973[0]!).singletonWord
            have hs : rawFrame00Block3972.size=256 := beq_iff_eq.mp rawFrame00Block3972_size_checked
            have hh := of_decide_eq_true rawFrame00Block3973_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3973[255]!).singletonWord<(rawFrame00Block3974[0]!).singletonWord
            have hs : rawFrame00Block3973.size=256 := beq_iff_eq.mp rawFrame00Block3973_size_checked
            have hh := of_decide_eq_true rawFrame00Block3974_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3974[255]!).singletonWord<(rawFrame00Block3975[0]!).singletonWord
            have hs : rawFrame00Block3974.size=256 := beq_iff_eq.mp rawFrame00Block3974_size_checked
            have hh := of_decide_eq_true rawFrame00Block3975_boundary_checked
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
            change (rawFrame00Block3975[255]!).singletonWord<(rawFrame00Block3976[0]!).singletonWord
            have hs : rawFrame00Block3975.size=256 := beq_iff_eq.mp rawFrame00Block3975_size_checked
            have hh := of_decide_eq_true rawFrame00Block3976_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3976[255]!).singletonWord<(rawFrame00Block3977[0]!).singletonWord
            have hs : rawFrame00Block3976.size=256 := beq_iff_eq.mp rawFrame00Block3976_size_checked
            have hh := of_decide_eq_true rawFrame00Block3977_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3977[255]!).singletonWord<(rawFrame00Block3978[0]!).singletonWord
            have hs : rawFrame00Block3977.size=256 := beq_iff_eq.mp rawFrame00Block3977_size_checked
            have hh := of_decide_eq_true rawFrame00Block3978_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3978[255]!).singletonWord<(rawFrame00Block3979[0]!).singletonWord
            have hs : rawFrame00Block3978.size=256 := beq_iff_eq.mp rawFrame00Block3978_size_checked
            have hh := of_decide_eq_true rawFrame00Block3979_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3979[255]!).singletonWord<(rawFrame00Block3980[0]!).singletonWord
            have hs : rawFrame00Block3979.size=256 := beq_iff_eq.mp rawFrame00Block3979_size_checked
            have hh := of_decide_eq_true rawFrame00Block3980_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3980[255]!).singletonWord<(rawFrame00Block3981[0]!).singletonWord
            have hs : rawFrame00Block3980.size=256 := beq_iff_eq.mp rawFrame00Block3980_size_checked
            have hh := of_decide_eq_true rawFrame00Block3981_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3981[255]!).singletonWord<(rawFrame00Block3982[0]!).singletonWord
            have hs : rawFrame00Block3981.size=256 := beq_iff_eq.mp rawFrame00Block3981_size_checked
            have hh := of_decide_eq_true rawFrame00Block3982_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3982[255]!).singletonWord<(rawFrame00Block3983[0]!).singletonWord
            have hs : rawFrame00Block3982.size=256 := beq_iff_eq.mp rawFrame00Block3982_size_checked
            have hh := of_decide_eq_true rawFrame00Block3983_boundary_checked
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
            change (rawFrame00Block3983[255]!).singletonWord<(rawFrame00Block3984[0]!).singletonWord
            have hs : rawFrame00Block3983.size=256 := beq_iff_eq.mp rawFrame00Block3983_size_checked
            have hh := of_decide_eq_true rawFrame00Block3984_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3984[255]!).singletonWord<(rawFrame00Block3985[0]!).singletonWord
            have hs : rawFrame00Block3984.size=256 := beq_iff_eq.mp rawFrame00Block3984_size_checked
            have hh := of_decide_eq_true rawFrame00Block3985_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3985[255]!).singletonWord<(rawFrame00Block3986[0]!).singletonWord
            have hs : rawFrame00Block3985.size=256 := beq_iff_eq.mp rawFrame00Block3985_size_checked
            have hh := of_decide_eq_true rawFrame00Block3986_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3986[255]!).singletonWord<(rawFrame00Block3987[0]!).singletonWord
            have hs : rawFrame00Block3986.size=256 := beq_iff_eq.mp rawFrame00Block3986_size_checked
            have hh := of_decide_eq_true rawFrame00Block3987_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3987[255]!).singletonWord<(rawFrame00Block3988[0]!).singletonWord
            have hs : rawFrame00Block3987.size=256 := beq_iff_eq.mp rawFrame00Block3987_size_checked
            have hh := of_decide_eq_true rawFrame00Block3988_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3988[255]!).singletonWord<(rawFrame00Block3989[0]!).singletonWord
            have hs : rawFrame00Block3988.size=256 := beq_iff_eq.mp rawFrame00Block3988_size_checked
            have hh := of_decide_eq_true rawFrame00Block3989_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3989[255]!).singletonWord<(rawFrame00Block3990[0]!).singletonWord
            have hs : rawFrame00Block3989.size=256 := beq_iff_eq.mp rawFrame00Block3989_size_checked
            have hh := of_decide_eq_true rawFrame00Block3990_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3990[255]!).singletonWord<(rawFrame00Block3991[0]!).singletonWord
            have hs : rawFrame00Block3990.size=256 := beq_iff_eq.mp rawFrame00Block3990_size_checked
            have hh := of_decide_eq_true rawFrame00Block3991_boundary_checked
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
            change (rawFrame00Block3991[255]!).singletonWord<(rawFrame00Block3992[0]!).singletonWord
            have hs : rawFrame00Block3991.size=256 := beq_iff_eq.mp rawFrame00Block3991_size_checked
            have hh := of_decide_eq_true rawFrame00Block3992_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3992[255]!).singletonWord<(rawFrame00Block3993[0]!).singletonWord
            have hs : rawFrame00Block3992.size=256 := beq_iff_eq.mp rawFrame00Block3992_size_checked
            have hh := of_decide_eq_true rawFrame00Block3993_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3993[255]!).singletonWord<(rawFrame00Block3994[0]!).singletonWord
            have hs : rawFrame00Block3993.size=256 := beq_iff_eq.mp rawFrame00Block3993_size_checked
            have hh := of_decide_eq_true rawFrame00Block3994_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3994[255]!).singletonWord<(rawFrame00Block3995[0]!).singletonWord
            have hs : rawFrame00Block3994.size=256 := beq_iff_eq.mp rawFrame00Block3994_size_checked
            have hh := of_decide_eq_true rawFrame00Block3995_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3995[255]!).singletonWord<(rawFrame00Block3996[0]!).singletonWord
            have hs : rawFrame00Block3995.size=256 := beq_iff_eq.mp rawFrame00Block3995_size_checked
            have hh := of_decide_eq_true rawFrame00Block3996_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3996[255]!).singletonWord<(rawFrame00Block3997[0]!).singletonWord
            have hs : rawFrame00Block3996.size=256 := beq_iff_eq.mp rawFrame00Block3996_size_checked
            have hh := of_decide_eq_true rawFrame00Block3997_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3997[255]!).singletonWord<(rawFrame00Block3998[0]!).singletonWord
            have hs : rawFrame00Block3997.size=256 := beq_iff_eq.mp rawFrame00Block3997_size_checked
            have hh := of_decide_eq_true rawFrame00Block3998_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3998[255]!).singletonWord<(rawFrame00Block3999[0]!).singletonWord
            have hs : rawFrame00Block3998.size=256 := beq_iff_eq.mp rawFrame00Block3998_size_checked
            have hh := of_decide_eq_true rawFrame00Block3999_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00124_checked
#print axioms RawPart00124_size
#print axioms RawPart00124_boundary

end TanukiP62.RawSyndromeCover.CertificateData
