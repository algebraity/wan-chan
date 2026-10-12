import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00098Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part098Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part097Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00098_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00098Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3136=true
              exact rawFrame00Block3136_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3137=true
              exact rawFrame00Block3137_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3138=true
              exact rawFrame00Block3138_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3139=true
              exact rawFrame00Block3139_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3140=true
              exact rawFrame00Block3140_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3141=true
              exact rawFrame00Block3141_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3142=true
              exact rawFrame00Block3142_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3143=true
              exact rawFrame00Block3143_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3144=true
              exact rawFrame00Block3144_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3145=true
              exact rawFrame00Block3145_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3146=true
              exact rawFrame00Block3146_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3147=true
              exact rawFrame00Block3147_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3148=true
              exact rawFrame00Block3148_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3149=true
              exact rawFrame00Block3149_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3150=true
              exact rawFrame00Block3150_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3151=true
              exact rawFrame00Block3151_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3152=true
              exact rawFrame00Block3152_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3153=true
              exact rawFrame00Block3153_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3154=true
              exact rawFrame00Block3154_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3155=true
              exact rawFrame00Block3155_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3156=true
              exact rawFrame00Block3156_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3157=true
              exact rawFrame00Block3157_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3158=true
              exact rawFrame00Block3158_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3159=true
              exact rawFrame00Block3159_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3160=true
              exact rawFrame00Block3160_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3161=true
              exact rawFrame00Block3161_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3162=true
              exact rawFrame00Block3162_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3163=true
              exact rawFrame00Block3163_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3164=true
              exact rawFrame00Block3164_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3165=true
              exact rawFrame00Block3165_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3166=true
              exact rawFrame00Block3166_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3167=true
              exact rawFrame00Block3167_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00098Lookup b)=true
    rw [show rawPart00098Lookup b=#[] by simp only [rawPart00098Lookup,if_neg hc]]
    rfl

theorem RawPart00098_size (b : Nat) (hb : b<32) : (rawPart00098Lookup b).size=min 256 (1562275-256*(3136+b)) := by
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
              change rawFrame00Block3136.size=min 256 (1562275-256*(3136+0))
              have he : min 256 (1562275-256*(3136+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3136_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3137.size=min 256 (1562275-256*(3136+1))
              have he : min 256 (1562275-256*(3136+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3137_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3138.size=min 256 (1562275-256*(3136+2))
              have he : min 256 (1562275-256*(3136+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3138_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3139.size=min 256 (1562275-256*(3136+3))
              have he : min 256 (1562275-256*(3136+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3139_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3140.size=min 256 (1562275-256*(3136+4))
              have he : min 256 (1562275-256*(3136+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3140_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3141.size=min 256 (1562275-256*(3136+5))
              have he : min 256 (1562275-256*(3136+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3141_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3142.size=min 256 (1562275-256*(3136+6))
              have he : min 256 (1562275-256*(3136+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3142_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3143.size=min 256 (1562275-256*(3136+7))
              have he : min 256 (1562275-256*(3136+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3143_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3144.size=min 256 (1562275-256*(3136+8))
              have he : min 256 (1562275-256*(3136+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3144_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3145.size=min 256 (1562275-256*(3136+9))
              have he : min 256 (1562275-256*(3136+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3145_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3146.size=min 256 (1562275-256*(3136+10))
              have he : min 256 (1562275-256*(3136+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3146_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3147.size=min 256 (1562275-256*(3136+11))
              have he : min 256 (1562275-256*(3136+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3147_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3148.size=min 256 (1562275-256*(3136+12))
              have he : min 256 (1562275-256*(3136+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3148_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3149.size=min 256 (1562275-256*(3136+13))
              have he : min 256 (1562275-256*(3136+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3149_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3150.size=min 256 (1562275-256*(3136+14))
              have he : min 256 (1562275-256*(3136+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3150_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3151.size=min 256 (1562275-256*(3136+15))
              have he : min 256 (1562275-256*(3136+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3151_size_checked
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
              change rawFrame00Block3152.size=min 256 (1562275-256*(3136+16))
              have he : min 256 (1562275-256*(3136+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3152_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3153.size=min 256 (1562275-256*(3136+17))
              have he : min 256 (1562275-256*(3136+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3153_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3154.size=min 256 (1562275-256*(3136+18))
              have he : min 256 (1562275-256*(3136+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3154_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3155.size=min 256 (1562275-256*(3136+19))
              have he : min 256 (1562275-256*(3136+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3155_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3156.size=min 256 (1562275-256*(3136+20))
              have he : min 256 (1562275-256*(3136+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3156_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3157.size=min 256 (1562275-256*(3136+21))
              have he : min 256 (1562275-256*(3136+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3157_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3158.size=min 256 (1562275-256*(3136+22))
              have he : min 256 (1562275-256*(3136+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3158_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3159.size=min 256 (1562275-256*(3136+23))
              have he : min 256 (1562275-256*(3136+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3159_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3160.size=min 256 (1562275-256*(3136+24))
              have he : min 256 (1562275-256*(3136+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3160_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3161.size=min 256 (1562275-256*(3136+25))
              have he : min 256 (1562275-256*(3136+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3161_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3162.size=min 256 (1562275-256*(3136+26))
              have he : min 256 (1562275-256*(3136+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3162_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3163.size=min 256 (1562275-256*(3136+27))
              have he : min 256 (1562275-256*(3136+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3163_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3164.size=min 256 (1562275-256*(3136+28))
              have he : min 256 (1562275-256*(3136+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3164_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3165.size=min 256 (1562275-256*(3136+29))
              have he : min 256 (1562275-256*(3136+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3165_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3166.size=min 256 (1562275-256*(3136+30))
              have he : min 256 (1562275-256*(3136+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3166_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3167.size=min 256 (1562275-256*(3136+31))
              have he : min 256 (1562275-256*(3136+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3167_size_checked
  ·
    have he : 1562275≤256*(3136+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00098Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00098_boundary (b : Nat) (hb : b<32) (hpos : 0<3136+b) (hactive : 256*(3136+b)<1562275) :
    ((if b=0 then rawPart00098Previous else rawPart00098Lookup (b-1))[255]!).singletonWord <
      ((rawPart00098Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3135[255]!).singletonWord<(rawFrame00Block3136[0]!).singletonWord
            have hs : rawFrame00Block3135.size=256 := beq_iff_eq.mp rawFrame00Block3135_size_checked
            have hh := of_decide_eq_true rawFrame00Block3136_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3136[255]!).singletonWord<(rawFrame00Block3137[0]!).singletonWord
            have hs : rawFrame00Block3136.size=256 := beq_iff_eq.mp rawFrame00Block3136_size_checked
            have hh := of_decide_eq_true rawFrame00Block3137_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3137[255]!).singletonWord<(rawFrame00Block3138[0]!).singletonWord
            have hs : rawFrame00Block3137.size=256 := beq_iff_eq.mp rawFrame00Block3137_size_checked
            have hh := of_decide_eq_true rawFrame00Block3138_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3138[255]!).singletonWord<(rawFrame00Block3139[0]!).singletonWord
            have hs : rawFrame00Block3138.size=256 := beq_iff_eq.mp rawFrame00Block3138_size_checked
            have hh := of_decide_eq_true rawFrame00Block3139_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3139[255]!).singletonWord<(rawFrame00Block3140[0]!).singletonWord
            have hs : rawFrame00Block3139.size=256 := beq_iff_eq.mp rawFrame00Block3139_size_checked
            have hh := of_decide_eq_true rawFrame00Block3140_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3140[255]!).singletonWord<(rawFrame00Block3141[0]!).singletonWord
            have hs : rawFrame00Block3140.size=256 := beq_iff_eq.mp rawFrame00Block3140_size_checked
            have hh := of_decide_eq_true rawFrame00Block3141_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3141[255]!).singletonWord<(rawFrame00Block3142[0]!).singletonWord
            have hs : rawFrame00Block3141.size=256 := beq_iff_eq.mp rawFrame00Block3141_size_checked
            have hh := of_decide_eq_true rawFrame00Block3142_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3142[255]!).singletonWord<(rawFrame00Block3143[0]!).singletonWord
            have hs : rawFrame00Block3142.size=256 := beq_iff_eq.mp rawFrame00Block3142_size_checked
            have hh := of_decide_eq_true rawFrame00Block3143_boundary_checked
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
            change (rawFrame00Block3143[255]!).singletonWord<(rawFrame00Block3144[0]!).singletonWord
            have hs : rawFrame00Block3143.size=256 := beq_iff_eq.mp rawFrame00Block3143_size_checked
            have hh := of_decide_eq_true rawFrame00Block3144_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3144[255]!).singletonWord<(rawFrame00Block3145[0]!).singletonWord
            have hs : rawFrame00Block3144.size=256 := beq_iff_eq.mp rawFrame00Block3144_size_checked
            have hh := of_decide_eq_true rawFrame00Block3145_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3145[255]!).singletonWord<(rawFrame00Block3146[0]!).singletonWord
            have hs : rawFrame00Block3145.size=256 := beq_iff_eq.mp rawFrame00Block3145_size_checked
            have hh := of_decide_eq_true rawFrame00Block3146_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3146[255]!).singletonWord<(rawFrame00Block3147[0]!).singletonWord
            have hs : rawFrame00Block3146.size=256 := beq_iff_eq.mp rawFrame00Block3146_size_checked
            have hh := of_decide_eq_true rawFrame00Block3147_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3147[255]!).singletonWord<(rawFrame00Block3148[0]!).singletonWord
            have hs : rawFrame00Block3147.size=256 := beq_iff_eq.mp rawFrame00Block3147_size_checked
            have hh := of_decide_eq_true rawFrame00Block3148_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3148[255]!).singletonWord<(rawFrame00Block3149[0]!).singletonWord
            have hs : rawFrame00Block3148.size=256 := beq_iff_eq.mp rawFrame00Block3148_size_checked
            have hh := of_decide_eq_true rawFrame00Block3149_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3149[255]!).singletonWord<(rawFrame00Block3150[0]!).singletonWord
            have hs : rawFrame00Block3149.size=256 := beq_iff_eq.mp rawFrame00Block3149_size_checked
            have hh := of_decide_eq_true rawFrame00Block3150_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3150[255]!).singletonWord<(rawFrame00Block3151[0]!).singletonWord
            have hs : rawFrame00Block3150.size=256 := beq_iff_eq.mp rawFrame00Block3150_size_checked
            have hh := of_decide_eq_true rawFrame00Block3151_boundary_checked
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
            change (rawFrame00Block3151[255]!).singletonWord<(rawFrame00Block3152[0]!).singletonWord
            have hs : rawFrame00Block3151.size=256 := beq_iff_eq.mp rawFrame00Block3151_size_checked
            have hh := of_decide_eq_true rawFrame00Block3152_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3152[255]!).singletonWord<(rawFrame00Block3153[0]!).singletonWord
            have hs : rawFrame00Block3152.size=256 := beq_iff_eq.mp rawFrame00Block3152_size_checked
            have hh := of_decide_eq_true rawFrame00Block3153_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3153[255]!).singletonWord<(rawFrame00Block3154[0]!).singletonWord
            have hs : rawFrame00Block3153.size=256 := beq_iff_eq.mp rawFrame00Block3153_size_checked
            have hh := of_decide_eq_true rawFrame00Block3154_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3154[255]!).singletonWord<(rawFrame00Block3155[0]!).singletonWord
            have hs : rawFrame00Block3154.size=256 := beq_iff_eq.mp rawFrame00Block3154_size_checked
            have hh := of_decide_eq_true rawFrame00Block3155_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3155[255]!).singletonWord<(rawFrame00Block3156[0]!).singletonWord
            have hs : rawFrame00Block3155.size=256 := beq_iff_eq.mp rawFrame00Block3155_size_checked
            have hh := of_decide_eq_true rawFrame00Block3156_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3156[255]!).singletonWord<(rawFrame00Block3157[0]!).singletonWord
            have hs : rawFrame00Block3156.size=256 := beq_iff_eq.mp rawFrame00Block3156_size_checked
            have hh := of_decide_eq_true rawFrame00Block3157_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3157[255]!).singletonWord<(rawFrame00Block3158[0]!).singletonWord
            have hs : rawFrame00Block3157.size=256 := beq_iff_eq.mp rawFrame00Block3157_size_checked
            have hh := of_decide_eq_true rawFrame00Block3158_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3158[255]!).singletonWord<(rawFrame00Block3159[0]!).singletonWord
            have hs : rawFrame00Block3158.size=256 := beq_iff_eq.mp rawFrame00Block3158_size_checked
            have hh := of_decide_eq_true rawFrame00Block3159_boundary_checked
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
            change (rawFrame00Block3159[255]!).singletonWord<(rawFrame00Block3160[0]!).singletonWord
            have hs : rawFrame00Block3159.size=256 := beq_iff_eq.mp rawFrame00Block3159_size_checked
            have hh := of_decide_eq_true rawFrame00Block3160_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3160[255]!).singletonWord<(rawFrame00Block3161[0]!).singletonWord
            have hs : rawFrame00Block3160.size=256 := beq_iff_eq.mp rawFrame00Block3160_size_checked
            have hh := of_decide_eq_true rawFrame00Block3161_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3161[255]!).singletonWord<(rawFrame00Block3162[0]!).singletonWord
            have hs : rawFrame00Block3161.size=256 := beq_iff_eq.mp rawFrame00Block3161_size_checked
            have hh := of_decide_eq_true rawFrame00Block3162_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3162[255]!).singletonWord<(rawFrame00Block3163[0]!).singletonWord
            have hs : rawFrame00Block3162.size=256 := beq_iff_eq.mp rawFrame00Block3162_size_checked
            have hh := of_decide_eq_true rawFrame00Block3163_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3163[255]!).singletonWord<(rawFrame00Block3164[0]!).singletonWord
            have hs : rawFrame00Block3163.size=256 := beq_iff_eq.mp rawFrame00Block3163_size_checked
            have hh := of_decide_eq_true rawFrame00Block3164_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3164[255]!).singletonWord<(rawFrame00Block3165[0]!).singletonWord
            have hs : rawFrame00Block3164.size=256 := beq_iff_eq.mp rawFrame00Block3164_size_checked
            have hh := of_decide_eq_true rawFrame00Block3165_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3165[255]!).singletonWord<(rawFrame00Block3166[0]!).singletonWord
            have hs : rawFrame00Block3165.size=256 := beq_iff_eq.mp rawFrame00Block3165_size_checked
            have hh := of_decide_eq_true rawFrame00Block3166_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3166[255]!).singletonWord<(rawFrame00Block3167[0]!).singletonWord
            have hs : rawFrame00Block3166.size=256 := beq_iff_eq.mp rawFrame00Block3166_size_checked
            have hh := of_decide_eq_true rawFrame00Block3167_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00098_checked
#print axioms RawPart00098_size
#print axioms RawPart00098_boundary

end TanukiP62.RawSyndromeCover.CertificateData
