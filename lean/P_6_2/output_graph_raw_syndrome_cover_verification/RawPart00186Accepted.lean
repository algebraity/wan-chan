import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00186Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part186Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part185Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00186_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00186Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5952=true
              exact rawFrame00Block5952_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5953=true
              exact rawFrame00Block5953_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5954=true
              exact rawFrame00Block5954_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5955=true
              exact rawFrame00Block5955_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5956=true
              exact rawFrame00Block5956_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5957=true
              exact rawFrame00Block5957_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5958=true
              exact rawFrame00Block5958_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5959=true
              exact rawFrame00Block5959_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5960=true
              exact rawFrame00Block5960_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5961=true
              exact rawFrame00Block5961_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5962=true
              exact rawFrame00Block5962_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5963=true
              exact rawFrame00Block5963_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5964=true
              exact rawFrame00Block5964_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5965=true
              exact rawFrame00Block5965_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5966=true
              exact rawFrame00Block5966_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5967=true
              exact rawFrame00Block5967_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5968=true
              exact rawFrame00Block5968_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5969=true
              exact rawFrame00Block5969_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5970=true
              exact rawFrame00Block5970_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5971=true
              exact rawFrame00Block5971_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5972=true
              exact rawFrame00Block5972_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5973=true
              exact rawFrame00Block5973_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5974=true
              exact rawFrame00Block5974_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5975=true
              exact rawFrame00Block5975_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5976=true
              exact rawFrame00Block5976_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5977=true
              exact rawFrame00Block5977_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5978=true
              exact rawFrame00Block5978_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5979=true
              exact rawFrame00Block5979_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5980=true
              exact rawFrame00Block5980_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5981=true
              exact rawFrame00Block5981_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5982=true
              exact rawFrame00Block5982_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5983=true
              exact rawFrame00Block5983_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00186Lookup b)=true
    rw [show rawPart00186Lookup b=#[] by simp only [rawPart00186Lookup,if_neg hc]]
    rfl

theorem RawPart00186_size (b : Nat) (hb : b<32) : (rawPart00186Lookup b).size=min 256 (1562275-256*(5952+b)) := by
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
              change rawFrame00Block5952.size=min 256 (1562275-256*(5952+0))
              have he : min 256 (1562275-256*(5952+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5952_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5953.size=min 256 (1562275-256*(5952+1))
              have he : min 256 (1562275-256*(5952+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5953_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5954.size=min 256 (1562275-256*(5952+2))
              have he : min 256 (1562275-256*(5952+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5954_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5955.size=min 256 (1562275-256*(5952+3))
              have he : min 256 (1562275-256*(5952+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5955_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5956.size=min 256 (1562275-256*(5952+4))
              have he : min 256 (1562275-256*(5952+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5956_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5957.size=min 256 (1562275-256*(5952+5))
              have he : min 256 (1562275-256*(5952+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5957_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5958.size=min 256 (1562275-256*(5952+6))
              have he : min 256 (1562275-256*(5952+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5958_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5959.size=min 256 (1562275-256*(5952+7))
              have he : min 256 (1562275-256*(5952+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5959_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5960.size=min 256 (1562275-256*(5952+8))
              have he : min 256 (1562275-256*(5952+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5960_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5961.size=min 256 (1562275-256*(5952+9))
              have he : min 256 (1562275-256*(5952+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5961_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5962.size=min 256 (1562275-256*(5952+10))
              have he : min 256 (1562275-256*(5952+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5962_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5963.size=min 256 (1562275-256*(5952+11))
              have he : min 256 (1562275-256*(5952+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5963_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5964.size=min 256 (1562275-256*(5952+12))
              have he : min 256 (1562275-256*(5952+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5964_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5965.size=min 256 (1562275-256*(5952+13))
              have he : min 256 (1562275-256*(5952+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5965_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5966.size=min 256 (1562275-256*(5952+14))
              have he : min 256 (1562275-256*(5952+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5966_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5967.size=min 256 (1562275-256*(5952+15))
              have he : min 256 (1562275-256*(5952+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5967_size_checked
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
              change rawFrame00Block5968.size=min 256 (1562275-256*(5952+16))
              have he : min 256 (1562275-256*(5952+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5968_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5969.size=min 256 (1562275-256*(5952+17))
              have he : min 256 (1562275-256*(5952+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5969_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5970.size=min 256 (1562275-256*(5952+18))
              have he : min 256 (1562275-256*(5952+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5970_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5971.size=min 256 (1562275-256*(5952+19))
              have he : min 256 (1562275-256*(5952+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5971_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5972.size=min 256 (1562275-256*(5952+20))
              have he : min 256 (1562275-256*(5952+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5972_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5973.size=min 256 (1562275-256*(5952+21))
              have he : min 256 (1562275-256*(5952+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5973_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5974.size=min 256 (1562275-256*(5952+22))
              have he : min 256 (1562275-256*(5952+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5974_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5975.size=min 256 (1562275-256*(5952+23))
              have he : min 256 (1562275-256*(5952+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5975_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5976.size=min 256 (1562275-256*(5952+24))
              have he : min 256 (1562275-256*(5952+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5976_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5977.size=min 256 (1562275-256*(5952+25))
              have he : min 256 (1562275-256*(5952+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5977_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5978.size=min 256 (1562275-256*(5952+26))
              have he : min 256 (1562275-256*(5952+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5978_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5979.size=min 256 (1562275-256*(5952+27))
              have he : min 256 (1562275-256*(5952+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5979_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5980.size=min 256 (1562275-256*(5952+28))
              have he : min 256 (1562275-256*(5952+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5980_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5981.size=min 256 (1562275-256*(5952+29))
              have he : min 256 (1562275-256*(5952+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5981_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5982.size=min 256 (1562275-256*(5952+30))
              have he : min 256 (1562275-256*(5952+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5982_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5983.size=min 256 (1562275-256*(5952+31))
              have he : min 256 (1562275-256*(5952+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5983_size_checked
  ·
    have he : 1562275≤256*(5952+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00186Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00186_boundary (b : Nat) (hb : b<32) (hpos : 0<5952+b) (hactive : 256*(5952+b)<1562275) :
    ((if b=0 then rawPart00186Previous else rawPart00186Lookup (b-1))[255]!).singletonWord <
      ((rawPart00186Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5951[255]!).singletonWord<(rawFrame00Block5952[0]!).singletonWord
            have hs : rawFrame00Block5951.size=256 := beq_iff_eq.mp rawFrame00Block5951_size_checked
            have hh := of_decide_eq_true rawFrame00Block5952_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5952[255]!).singletonWord<(rawFrame00Block5953[0]!).singletonWord
            have hs : rawFrame00Block5952.size=256 := beq_iff_eq.mp rawFrame00Block5952_size_checked
            have hh := of_decide_eq_true rawFrame00Block5953_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5953[255]!).singletonWord<(rawFrame00Block5954[0]!).singletonWord
            have hs : rawFrame00Block5953.size=256 := beq_iff_eq.mp rawFrame00Block5953_size_checked
            have hh := of_decide_eq_true rawFrame00Block5954_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5954[255]!).singletonWord<(rawFrame00Block5955[0]!).singletonWord
            have hs : rawFrame00Block5954.size=256 := beq_iff_eq.mp rawFrame00Block5954_size_checked
            have hh := of_decide_eq_true rawFrame00Block5955_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5955[255]!).singletonWord<(rawFrame00Block5956[0]!).singletonWord
            have hs : rawFrame00Block5955.size=256 := beq_iff_eq.mp rawFrame00Block5955_size_checked
            have hh := of_decide_eq_true rawFrame00Block5956_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5956[255]!).singletonWord<(rawFrame00Block5957[0]!).singletonWord
            have hs : rawFrame00Block5956.size=256 := beq_iff_eq.mp rawFrame00Block5956_size_checked
            have hh := of_decide_eq_true rawFrame00Block5957_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5957[255]!).singletonWord<(rawFrame00Block5958[0]!).singletonWord
            have hs : rawFrame00Block5957.size=256 := beq_iff_eq.mp rawFrame00Block5957_size_checked
            have hh := of_decide_eq_true rawFrame00Block5958_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5958[255]!).singletonWord<(rawFrame00Block5959[0]!).singletonWord
            have hs : rawFrame00Block5958.size=256 := beq_iff_eq.mp rawFrame00Block5958_size_checked
            have hh := of_decide_eq_true rawFrame00Block5959_boundary_checked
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
            change (rawFrame00Block5959[255]!).singletonWord<(rawFrame00Block5960[0]!).singletonWord
            have hs : rawFrame00Block5959.size=256 := beq_iff_eq.mp rawFrame00Block5959_size_checked
            have hh := of_decide_eq_true rawFrame00Block5960_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5960[255]!).singletonWord<(rawFrame00Block5961[0]!).singletonWord
            have hs : rawFrame00Block5960.size=256 := beq_iff_eq.mp rawFrame00Block5960_size_checked
            have hh := of_decide_eq_true rawFrame00Block5961_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5961[255]!).singletonWord<(rawFrame00Block5962[0]!).singletonWord
            have hs : rawFrame00Block5961.size=256 := beq_iff_eq.mp rawFrame00Block5961_size_checked
            have hh := of_decide_eq_true rawFrame00Block5962_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5962[255]!).singletonWord<(rawFrame00Block5963[0]!).singletonWord
            have hs : rawFrame00Block5962.size=256 := beq_iff_eq.mp rawFrame00Block5962_size_checked
            have hh := of_decide_eq_true rawFrame00Block5963_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5963[255]!).singletonWord<(rawFrame00Block5964[0]!).singletonWord
            have hs : rawFrame00Block5963.size=256 := beq_iff_eq.mp rawFrame00Block5963_size_checked
            have hh := of_decide_eq_true rawFrame00Block5964_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5964[255]!).singletonWord<(rawFrame00Block5965[0]!).singletonWord
            have hs : rawFrame00Block5964.size=256 := beq_iff_eq.mp rawFrame00Block5964_size_checked
            have hh := of_decide_eq_true rawFrame00Block5965_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5965[255]!).singletonWord<(rawFrame00Block5966[0]!).singletonWord
            have hs : rawFrame00Block5965.size=256 := beq_iff_eq.mp rawFrame00Block5965_size_checked
            have hh := of_decide_eq_true rawFrame00Block5966_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5966[255]!).singletonWord<(rawFrame00Block5967[0]!).singletonWord
            have hs : rawFrame00Block5966.size=256 := beq_iff_eq.mp rawFrame00Block5966_size_checked
            have hh := of_decide_eq_true rawFrame00Block5967_boundary_checked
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
            change (rawFrame00Block5967[255]!).singletonWord<(rawFrame00Block5968[0]!).singletonWord
            have hs : rawFrame00Block5967.size=256 := beq_iff_eq.mp rawFrame00Block5967_size_checked
            have hh := of_decide_eq_true rawFrame00Block5968_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5968[255]!).singletonWord<(rawFrame00Block5969[0]!).singletonWord
            have hs : rawFrame00Block5968.size=256 := beq_iff_eq.mp rawFrame00Block5968_size_checked
            have hh := of_decide_eq_true rawFrame00Block5969_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5969[255]!).singletonWord<(rawFrame00Block5970[0]!).singletonWord
            have hs : rawFrame00Block5969.size=256 := beq_iff_eq.mp rawFrame00Block5969_size_checked
            have hh := of_decide_eq_true rawFrame00Block5970_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5970[255]!).singletonWord<(rawFrame00Block5971[0]!).singletonWord
            have hs : rawFrame00Block5970.size=256 := beq_iff_eq.mp rawFrame00Block5970_size_checked
            have hh := of_decide_eq_true rawFrame00Block5971_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5971[255]!).singletonWord<(rawFrame00Block5972[0]!).singletonWord
            have hs : rawFrame00Block5971.size=256 := beq_iff_eq.mp rawFrame00Block5971_size_checked
            have hh := of_decide_eq_true rawFrame00Block5972_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5972[255]!).singletonWord<(rawFrame00Block5973[0]!).singletonWord
            have hs : rawFrame00Block5972.size=256 := beq_iff_eq.mp rawFrame00Block5972_size_checked
            have hh := of_decide_eq_true rawFrame00Block5973_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5973[255]!).singletonWord<(rawFrame00Block5974[0]!).singletonWord
            have hs : rawFrame00Block5973.size=256 := beq_iff_eq.mp rawFrame00Block5973_size_checked
            have hh := of_decide_eq_true rawFrame00Block5974_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5974[255]!).singletonWord<(rawFrame00Block5975[0]!).singletonWord
            have hs : rawFrame00Block5974.size=256 := beq_iff_eq.mp rawFrame00Block5974_size_checked
            have hh := of_decide_eq_true rawFrame00Block5975_boundary_checked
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
            change (rawFrame00Block5975[255]!).singletonWord<(rawFrame00Block5976[0]!).singletonWord
            have hs : rawFrame00Block5975.size=256 := beq_iff_eq.mp rawFrame00Block5975_size_checked
            have hh := of_decide_eq_true rawFrame00Block5976_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5976[255]!).singletonWord<(rawFrame00Block5977[0]!).singletonWord
            have hs : rawFrame00Block5976.size=256 := beq_iff_eq.mp rawFrame00Block5976_size_checked
            have hh := of_decide_eq_true rawFrame00Block5977_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5977[255]!).singletonWord<(rawFrame00Block5978[0]!).singletonWord
            have hs : rawFrame00Block5977.size=256 := beq_iff_eq.mp rawFrame00Block5977_size_checked
            have hh := of_decide_eq_true rawFrame00Block5978_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5978[255]!).singletonWord<(rawFrame00Block5979[0]!).singletonWord
            have hs : rawFrame00Block5978.size=256 := beq_iff_eq.mp rawFrame00Block5978_size_checked
            have hh := of_decide_eq_true rawFrame00Block5979_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5979[255]!).singletonWord<(rawFrame00Block5980[0]!).singletonWord
            have hs : rawFrame00Block5979.size=256 := beq_iff_eq.mp rawFrame00Block5979_size_checked
            have hh := of_decide_eq_true rawFrame00Block5980_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5980[255]!).singletonWord<(rawFrame00Block5981[0]!).singletonWord
            have hs : rawFrame00Block5980.size=256 := beq_iff_eq.mp rawFrame00Block5980_size_checked
            have hh := of_decide_eq_true rawFrame00Block5981_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5981[255]!).singletonWord<(rawFrame00Block5982[0]!).singletonWord
            have hs : rawFrame00Block5981.size=256 := beq_iff_eq.mp rawFrame00Block5981_size_checked
            have hh := of_decide_eq_true rawFrame00Block5982_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5982[255]!).singletonWord<(rawFrame00Block5983[0]!).singletonWord
            have hs : rawFrame00Block5982.size=256 := beq_iff_eq.mp rawFrame00Block5982_size_checked
            have hh := of_decide_eq_true rawFrame00Block5983_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00186_checked
#print axioms RawPart00186_size
#print axioms RawPart00186_boundary

end TanukiP62.RawSyndromeCover.CertificateData
