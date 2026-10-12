import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00093Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part093Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part092Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00093_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00093Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2976=true
              exact rawFrame00Block2976_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2977=true
              exact rawFrame00Block2977_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2978=true
              exact rawFrame00Block2978_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2979=true
              exact rawFrame00Block2979_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2980=true
              exact rawFrame00Block2980_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2981=true
              exact rawFrame00Block2981_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2982=true
              exact rawFrame00Block2982_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2983=true
              exact rawFrame00Block2983_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2984=true
              exact rawFrame00Block2984_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2985=true
              exact rawFrame00Block2985_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2986=true
              exact rawFrame00Block2986_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2987=true
              exact rawFrame00Block2987_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2988=true
              exact rawFrame00Block2988_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2989=true
              exact rawFrame00Block2989_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2990=true
              exact rawFrame00Block2990_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2991=true
              exact rawFrame00Block2991_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2992=true
              exact rawFrame00Block2992_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2993=true
              exact rawFrame00Block2993_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2994=true
              exact rawFrame00Block2994_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2995=true
              exact rawFrame00Block2995_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2996=true
              exact rawFrame00Block2996_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2997=true
              exact rawFrame00Block2997_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2998=true
              exact rawFrame00Block2998_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2999=true
              exact rawFrame00Block2999_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3000=true
              exact rawFrame00Block3000_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3001=true
              exact rawFrame00Block3001_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3002=true
              exact rawFrame00Block3002_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3003=true
              exact rawFrame00Block3003_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3004=true
              exact rawFrame00Block3004_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3005=true
              exact rawFrame00Block3005_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3006=true
              exact rawFrame00Block3006_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3007=true
              exact rawFrame00Block3007_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00093Lookup b)=true
    rw [show rawPart00093Lookup b=#[] by simp only [rawPart00093Lookup,if_neg hc]]
    rfl

theorem RawPart00093_size (b : Nat) (hb : b<32) : (rawPart00093Lookup b).size=min 256 (1562275-256*(2976+b)) := by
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
              change rawFrame00Block2976.size=min 256 (1562275-256*(2976+0))
              have he : min 256 (1562275-256*(2976+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2976_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2977.size=min 256 (1562275-256*(2976+1))
              have he : min 256 (1562275-256*(2976+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2977_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2978.size=min 256 (1562275-256*(2976+2))
              have he : min 256 (1562275-256*(2976+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2978_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2979.size=min 256 (1562275-256*(2976+3))
              have he : min 256 (1562275-256*(2976+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2979_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2980.size=min 256 (1562275-256*(2976+4))
              have he : min 256 (1562275-256*(2976+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2980_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2981.size=min 256 (1562275-256*(2976+5))
              have he : min 256 (1562275-256*(2976+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2981_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2982.size=min 256 (1562275-256*(2976+6))
              have he : min 256 (1562275-256*(2976+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2982_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2983.size=min 256 (1562275-256*(2976+7))
              have he : min 256 (1562275-256*(2976+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2983_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2984.size=min 256 (1562275-256*(2976+8))
              have he : min 256 (1562275-256*(2976+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2984_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2985.size=min 256 (1562275-256*(2976+9))
              have he : min 256 (1562275-256*(2976+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2985_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2986.size=min 256 (1562275-256*(2976+10))
              have he : min 256 (1562275-256*(2976+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2986_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2987.size=min 256 (1562275-256*(2976+11))
              have he : min 256 (1562275-256*(2976+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2987_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2988.size=min 256 (1562275-256*(2976+12))
              have he : min 256 (1562275-256*(2976+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2988_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2989.size=min 256 (1562275-256*(2976+13))
              have he : min 256 (1562275-256*(2976+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2989_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2990.size=min 256 (1562275-256*(2976+14))
              have he : min 256 (1562275-256*(2976+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2990_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2991.size=min 256 (1562275-256*(2976+15))
              have he : min 256 (1562275-256*(2976+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2991_size_checked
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
              change rawFrame00Block2992.size=min 256 (1562275-256*(2976+16))
              have he : min 256 (1562275-256*(2976+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2992_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2993.size=min 256 (1562275-256*(2976+17))
              have he : min 256 (1562275-256*(2976+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2993_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2994.size=min 256 (1562275-256*(2976+18))
              have he : min 256 (1562275-256*(2976+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2994_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2995.size=min 256 (1562275-256*(2976+19))
              have he : min 256 (1562275-256*(2976+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2995_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2996.size=min 256 (1562275-256*(2976+20))
              have he : min 256 (1562275-256*(2976+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2996_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2997.size=min 256 (1562275-256*(2976+21))
              have he : min 256 (1562275-256*(2976+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2997_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2998.size=min 256 (1562275-256*(2976+22))
              have he : min 256 (1562275-256*(2976+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2998_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2999.size=min 256 (1562275-256*(2976+23))
              have he : min 256 (1562275-256*(2976+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2999_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3000.size=min 256 (1562275-256*(2976+24))
              have he : min 256 (1562275-256*(2976+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3000_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3001.size=min 256 (1562275-256*(2976+25))
              have he : min 256 (1562275-256*(2976+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3001_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3002.size=min 256 (1562275-256*(2976+26))
              have he : min 256 (1562275-256*(2976+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3002_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3003.size=min 256 (1562275-256*(2976+27))
              have he : min 256 (1562275-256*(2976+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3003_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3004.size=min 256 (1562275-256*(2976+28))
              have he : min 256 (1562275-256*(2976+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3004_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3005.size=min 256 (1562275-256*(2976+29))
              have he : min 256 (1562275-256*(2976+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3005_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3006.size=min 256 (1562275-256*(2976+30))
              have he : min 256 (1562275-256*(2976+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3006_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3007.size=min 256 (1562275-256*(2976+31))
              have he : min 256 (1562275-256*(2976+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3007_size_checked
  ·
    have he : 1562275≤256*(2976+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00093Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00093_boundary (b : Nat) (hb : b<32) (hpos : 0<2976+b) (hactive : 256*(2976+b)<1562275) :
    ((if b=0 then rawPart00093Previous else rawPart00093Lookup (b-1))[255]!).singletonWord <
      ((rawPart00093Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2975[255]!).singletonWord<(rawFrame00Block2976[0]!).singletonWord
            have hs : rawFrame00Block2975.size=256 := beq_iff_eq.mp rawFrame00Block2975_size_checked
            have hh := of_decide_eq_true rawFrame00Block2976_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2976[255]!).singletonWord<(rawFrame00Block2977[0]!).singletonWord
            have hs : rawFrame00Block2976.size=256 := beq_iff_eq.mp rawFrame00Block2976_size_checked
            have hh := of_decide_eq_true rawFrame00Block2977_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2977[255]!).singletonWord<(rawFrame00Block2978[0]!).singletonWord
            have hs : rawFrame00Block2977.size=256 := beq_iff_eq.mp rawFrame00Block2977_size_checked
            have hh := of_decide_eq_true rawFrame00Block2978_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2978[255]!).singletonWord<(rawFrame00Block2979[0]!).singletonWord
            have hs : rawFrame00Block2978.size=256 := beq_iff_eq.mp rawFrame00Block2978_size_checked
            have hh := of_decide_eq_true rawFrame00Block2979_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2979[255]!).singletonWord<(rawFrame00Block2980[0]!).singletonWord
            have hs : rawFrame00Block2979.size=256 := beq_iff_eq.mp rawFrame00Block2979_size_checked
            have hh := of_decide_eq_true rawFrame00Block2980_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2980[255]!).singletonWord<(rawFrame00Block2981[0]!).singletonWord
            have hs : rawFrame00Block2980.size=256 := beq_iff_eq.mp rawFrame00Block2980_size_checked
            have hh := of_decide_eq_true rawFrame00Block2981_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2981[255]!).singletonWord<(rawFrame00Block2982[0]!).singletonWord
            have hs : rawFrame00Block2981.size=256 := beq_iff_eq.mp rawFrame00Block2981_size_checked
            have hh := of_decide_eq_true rawFrame00Block2982_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2982[255]!).singletonWord<(rawFrame00Block2983[0]!).singletonWord
            have hs : rawFrame00Block2982.size=256 := beq_iff_eq.mp rawFrame00Block2982_size_checked
            have hh := of_decide_eq_true rawFrame00Block2983_boundary_checked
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
            change (rawFrame00Block2983[255]!).singletonWord<(rawFrame00Block2984[0]!).singletonWord
            have hs : rawFrame00Block2983.size=256 := beq_iff_eq.mp rawFrame00Block2983_size_checked
            have hh := of_decide_eq_true rawFrame00Block2984_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2984[255]!).singletonWord<(rawFrame00Block2985[0]!).singletonWord
            have hs : rawFrame00Block2984.size=256 := beq_iff_eq.mp rawFrame00Block2984_size_checked
            have hh := of_decide_eq_true rawFrame00Block2985_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2985[255]!).singletonWord<(rawFrame00Block2986[0]!).singletonWord
            have hs : rawFrame00Block2985.size=256 := beq_iff_eq.mp rawFrame00Block2985_size_checked
            have hh := of_decide_eq_true rawFrame00Block2986_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2986[255]!).singletonWord<(rawFrame00Block2987[0]!).singletonWord
            have hs : rawFrame00Block2986.size=256 := beq_iff_eq.mp rawFrame00Block2986_size_checked
            have hh := of_decide_eq_true rawFrame00Block2987_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2987[255]!).singletonWord<(rawFrame00Block2988[0]!).singletonWord
            have hs : rawFrame00Block2987.size=256 := beq_iff_eq.mp rawFrame00Block2987_size_checked
            have hh := of_decide_eq_true rawFrame00Block2988_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2988[255]!).singletonWord<(rawFrame00Block2989[0]!).singletonWord
            have hs : rawFrame00Block2988.size=256 := beq_iff_eq.mp rawFrame00Block2988_size_checked
            have hh := of_decide_eq_true rawFrame00Block2989_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2989[255]!).singletonWord<(rawFrame00Block2990[0]!).singletonWord
            have hs : rawFrame00Block2989.size=256 := beq_iff_eq.mp rawFrame00Block2989_size_checked
            have hh := of_decide_eq_true rawFrame00Block2990_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2990[255]!).singletonWord<(rawFrame00Block2991[0]!).singletonWord
            have hs : rawFrame00Block2990.size=256 := beq_iff_eq.mp rawFrame00Block2990_size_checked
            have hh := of_decide_eq_true rawFrame00Block2991_boundary_checked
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
            change (rawFrame00Block2991[255]!).singletonWord<(rawFrame00Block2992[0]!).singletonWord
            have hs : rawFrame00Block2991.size=256 := beq_iff_eq.mp rawFrame00Block2991_size_checked
            have hh := of_decide_eq_true rawFrame00Block2992_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2992[255]!).singletonWord<(rawFrame00Block2993[0]!).singletonWord
            have hs : rawFrame00Block2992.size=256 := beq_iff_eq.mp rawFrame00Block2992_size_checked
            have hh := of_decide_eq_true rawFrame00Block2993_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2993[255]!).singletonWord<(rawFrame00Block2994[0]!).singletonWord
            have hs : rawFrame00Block2993.size=256 := beq_iff_eq.mp rawFrame00Block2993_size_checked
            have hh := of_decide_eq_true rawFrame00Block2994_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2994[255]!).singletonWord<(rawFrame00Block2995[0]!).singletonWord
            have hs : rawFrame00Block2994.size=256 := beq_iff_eq.mp rawFrame00Block2994_size_checked
            have hh := of_decide_eq_true rawFrame00Block2995_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2995[255]!).singletonWord<(rawFrame00Block2996[0]!).singletonWord
            have hs : rawFrame00Block2995.size=256 := beq_iff_eq.mp rawFrame00Block2995_size_checked
            have hh := of_decide_eq_true rawFrame00Block2996_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2996[255]!).singletonWord<(rawFrame00Block2997[0]!).singletonWord
            have hs : rawFrame00Block2996.size=256 := beq_iff_eq.mp rawFrame00Block2996_size_checked
            have hh := of_decide_eq_true rawFrame00Block2997_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2997[255]!).singletonWord<(rawFrame00Block2998[0]!).singletonWord
            have hs : rawFrame00Block2997.size=256 := beq_iff_eq.mp rawFrame00Block2997_size_checked
            have hh := of_decide_eq_true rawFrame00Block2998_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2998[255]!).singletonWord<(rawFrame00Block2999[0]!).singletonWord
            have hs : rawFrame00Block2998.size=256 := beq_iff_eq.mp rawFrame00Block2998_size_checked
            have hh := of_decide_eq_true rawFrame00Block2999_boundary_checked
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
            change (rawFrame00Block2999[255]!).singletonWord<(rawFrame00Block3000[0]!).singletonWord
            have hs : rawFrame00Block2999.size=256 := beq_iff_eq.mp rawFrame00Block2999_size_checked
            have hh := of_decide_eq_true rawFrame00Block3000_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3000[255]!).singletonWord<(rawFrame00Block3001[0]!).singletonWord
            have hs : rawFrame00Block3000.size=256 := beq_iff_eq.mp rawFrame00Block3000_size_checked
            have hh := of_decide_eq_true rawFrame00Block3001_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3001[255]!).singletonWord<(rawFrame00Block3002[0]!).singletonWord
            have hs : rawFrame00Block3001.size=256 := beq_iff_eq.mp rawFrame00Block3001_size_checked
            have hh := of_decide_eq_true rawFrame00Block3002_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3002[255]!).singletonWord<(rawFrame00Block3003[0]!).singletonWord
            have hs : rawFrame00Block3002.size=256 := beq_iff_eq.mp rawFrame00Block3002_size_checked
            have hh := of_decide_eq_true rawFrame00Block3003_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3003[255]!).singletonWord<(rawFrame00Block3004[0]!).singletonWord
            have hs : rawFrame00Block3003.size=256 := beq_iff_eq.mp rawFrame00Block3003_size_checked
            have hh := of_decide_eq_true rawFrame00Block3004_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3004[255]!).singletonWord<(rawFrame00Block3005[0]!).singletonWord
            have hs : rawFrame00Block3004.size=256 := beq_iff_eq.mp rawFrame00Block3004_size_checked
            have hh := of_decide_eq_true rawFrame00Block3005_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3005[255]!).singletonWord<(rawFrame00Block3006[0]!).singletonWord
            have hs : rawFrame00Block3005.size=256 := beq_iff_eq.mp rawFrame00Block3005_size_checked
            have hh := of_decide_eq_true rawFrame00Block3006_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3006[255]!).singletonWord<(rawFrame00Block3007[0]!).singletonWord
            have hs : rawFrame00Block3006.size=256 := beq_iff_eq.mp rawFrame00Block3006_size_checked
            have hh := of_decide_eq_true rawFrame00Block3007_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00093_checked
#print axioms RawPart00093_size
#print axioms RawPart00093_boundary

end TanukiP62.RawSyndromeCover.CertificateData
