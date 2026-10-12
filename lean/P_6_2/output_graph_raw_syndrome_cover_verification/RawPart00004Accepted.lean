import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00004Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part004Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part003Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00004_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00004Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0128=true
              exact rawFrame00Block0128_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0129=true
              exact rawFrame00Block0129_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0130=true
              exact rawFrame00Block0130_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0131=true
              exact rawFrame00Block0131_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0132=true
              exact rawFrame00Block0132_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0133=true
              exact rawFrame00Block0133_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0134=true
              exact rawFrame00Block0134_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0135=true
              exact rawFrame00Block0135_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0136=true
              exact rawFrame00Block0136_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0137=true
              exact rawFrame00Block0137_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0138=true
              exact rawFrame00Block0138_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0139=true
              exact rawFrame00Block0139_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0140=true
              exact rawFrame00Block0140_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0141=true
              exact rawFrame00Block0141_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0142=true
              exact rawFrame00Block0142_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0143=true
              exact rawFrame00Block0143_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0144=true
              exact rawFrame00Block0144_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0145=true
              exact rawFrame00Block0145_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0146=true
              exact rawFrame00Block0146_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0147=true
              exact rawFrame00Block0147_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0148=true
              exact rawFrame00Block0148_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0149=true
              exact rawFrame00Block0149_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0150=true
              exact rawFrame00Block0150_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0151=true
              exact rawFrame00Block0151_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0152=true
              exact rawFrame00Block0152_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0153=true
              exact rawFrame00Block0153_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0154=true
              exact rawFrame00Block0154_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0155=true
              exact rawFrame00Block0155_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0156=true
              exact rawFrame00Block0156_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0157=true
              exact rawFrame00Block0157_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0158=true
              exact rawFrame00Block0158_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0159=true
              exact rawFrame00Block0159_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00004Lookup b)=true
    rw [show rawPart00004Lookup b=#[] by simp only [rawPart00004Lookup,if_neg hc]]
    rfl

theorem RawPart00004_size (b : Nat) (hb : b<32) : (rawPart00004Lookup b).size=min 256 (1562275-256*(128+b)) := by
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
              change rawFrame00Block0128.size=min 256 (1562275-256*(128+0))
              have he : min 256 (1562275-256*(128+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0128_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0129.size=min 256 (1562275-256*(128+1))
              have he : min 256 (1562275-256*(128+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0129_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0130.size=min 256 (1562275-256*(128+2))
              have he : min 256 (1562275-256*(128+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0130_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0131.size=min 256 (1562275-256*(128+3))
              have he : min 256 (1562275-256*(128+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0131_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0132.size=min 256 (1562275-256*(128+4))
              have he : min 256 (1562275-256*(128+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0132_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0133.size=min 256 (1562275-256*(128+5))
              have he : min 256 (1562275-256*(128+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0133_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0134.size=min 256 (1562275-256*(128+6))
              have he : min 256 (1562275-256*(128+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0134_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0135.size=min 256 (1562275-256*(128+7))
              have he : min 256 (1562275-256*(128+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0135_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0136.size=min 256 (1562275-256*(128+8))
              have he : min 256 (1562275-256*(128+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0136_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0137.size=min 256 (1562275-256*(128+9))
              have he : min 256 (1562275-256*(128+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0137_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0138.size=min 256 (1562275-256*(128+10))
              have he : min 256 (1562275-256*(128+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0138_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0139.size=min 256 (1562275-256*(128+11))
              have he : min 256 (1562275-256*(128+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0139_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0140.size=min 256 (1562275-256*(128+12))
              have he : min 256 (1562275-256*(128+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0140_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0141.size=min 256 (1562275-256*(128+13))
              have he : min 256 (1562275-256*(128+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0141_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0142.size=min 256 (1562275-256*(128+14))
              have he : min 256 (1562275-256*(128+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0142_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0143.size=min 256 (1562275-256*(128+15))
              have he : min 256 (1562275-256*(128+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0143_size_checked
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
              change rawFrame00Block0144.size=min 256 (1562275-256*(128+16))
              have he : min 256 (1562275-256*(128+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0144_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0145.size=min 256 (1562275-256*(128+17))
              have he : min 256 (1562275-256*(128+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0145_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0146.size=min 256 (1562275-256*(128+18))
              have he : min 256 (1562275-256*(128+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0146_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0147.size=min 256 (1562275-256*(128+19))
              have he : min 256 (1562275-256*(128+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0147_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0148.size=min 256 (1562275-256*(128+20))
              have he : min 256 (1562275-256*(128+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0148_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0149.size=min 256 (1562275-256*(128+21))
              have he : min 256 (1562275-256*(128+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0149_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0150.size=min 256 (1562275-256*(128+22))
              have he : min 256 (1562275-256*(128+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0150_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0151.size=min 256 (1562275-256*(128+23))
              have he : min 256 (1562275-256*(128+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0151_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0152.size=min 256 (1562275-256*(128+24))
              have he : min 256 (1562275-256*(128+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0152_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0153.size=min 256 (1562275-256*(128+25))
              have he : min 256 (1562275-256*(128+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0153_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0154.size=min 256 (1562275-256*(128+26))
              have he : min 256 (1562275-256*(128+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0154_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0155.size=min 256 (1562275-256*(128+27))
              have he : min 256 (1562275-256*(128+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0155_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0156.size=min 256 (1562275-256*(128+28))
              have he : min 256 (1562275-256*(128+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0156_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0157.size=min 256 (1562275-256*(128+29))
              have he : min 256 (1562275-256*(128+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0157_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0158.size=min 256 (1562275-256*(128+30))
              have he : min 256 (1562275-256*(128+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0158_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0159.size=min 256 (1562275-256*(128+31))
              have he : min 256 (1562275-256*(128+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0159_size_checked
  ·
    have he : 1562275≤256*(128+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00004Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00004_boundary (b : Nat) (hb : b<32) (hpos : 0<128+b) (hactive : 256*(128+b)<1562275) :
    ((if b=0 then rawPart00004Previous else rawPart00004Lookup (b-1))[255]!).singletonWord <
      ((rawPart00004Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0127[255]!).singletonWord<(rawFrame00Block0128[0]!).singletonWord
            have hs : rawFrame00Block0127.size=256 := beq_iff_eq.mp rawFrame00Block0127_size_checked
            have hh := of_decide_eq_true rawFrame00Block0128_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0128[255]!).singletonWord<(rawFrame00Block0129[0]!).singletonWord
            have hs : rawFrame00Block0128.size=256 := beq_iff_eq.mp rawFrame00Block0128_size_checked
            have hh := of_decide_eq_true rawFrame00Block0129_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0129[255]!).singletonWord<(rawFrame00Block0130[0]!).singletonWord
            have hs : rawFrame00Block0129.size=256 := beq_iff_eq.mp rawFrame00Block0129_size_checked
            have hh := of_decide_eq_true rawFrame00Block0130_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0130[255]!).singletonWord<(rawFrame00Block0131[0]!).singletonWord
            have hs : rawFrame00Block0130.size=256 := beq_iff_eq.mp rawFrame00Block0130_size_checked
            have hh := of_decide_eq_true rawFrame00Block0131_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0131[255]!).singletonWord<(rawFrame00Block0132[0]!).singletonWord
            have hs : rawFrame00Block0131.size=256 := beq_iff_eq.mp rawFrame00Block0131_size_checked
            have hh := of_decide_eq_true rawFrame00Block0132_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0132[255]!).singletonWord<(rawFrame00Block0133[0]!).singletonWord
            have hs : rawFrame00Block0132.size=256 := beq_iff_eq.mp rawFrame00Block0132_size_checked
            have hh := of_decide_eq_true rawFrame00Block0133_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0133[255]!).singletonWord<(rawFrame00Block0134[0]!).singletonWord
            have hs : rawFrame00Block0133.size=256 := beq_iff_eq.mp rawFrame00Block0133_size_checked
            have hh := of_decide_eq_true rawFrame00Block0134_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0134[255]!).singletonWord<(rawFrame00Block0135[0]!).singletonWord
            have hs : rawFrame00Block0134.size=256 := beq_iff_eq.mp rawFrame00Block0134_size_checked
            have hh := of_decide_eq_true rawFrame00Block0135_boundary_checked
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
            change (rawFrame00Block0135[255]!).singletonWord<(rawFrame00Block0136[0]!).singletonWord
            have hs : rawFrame00Block0135.size=256 := beq_iff_eq.mp rawFrame00Block0135_size_checked
            have hh := of_decide_eq_true rawFrame00Block0136_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0136[255]!).singletonWord<(rawFrame00Block0137[0]!).singletonWord
            have hs : rawFrame00Block0136.size=256 := beq_iff_eq.mp rawFrame00Block0136_size_checked
            have hh := of_decide_eq_true rawFrame00Block0137_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0137[255]!).singletonWord<(rawFrame00Block0138[0]!).singletonWord
            have hs : rawFrame00Block0137.size=256 := beq_iff_eq.mp rawFrame00Block0137_size_checked
            have hh := of_decide_eq_true rawFrame00Block0138_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0138[255]!).singletonWord<(rawFrame00Block0139[0]!).singletonWord
            have hs : rawFrame00Block0138.size=256 := beq_iff_eq.mp rawFrame00Block0138_size_checked
            have hh := of_decide_eq_true rawFrame00Block0139_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0139[255]!).singletonWord<(rawFrame00Block0140[0]!).singletonWord
            have hs : rawFrame00Block0139.size=256 := beq_iff_eq.mp rawFrame00Block0139_size_checked
            have hh := of_decide_eq_true rawFrame00Block0140_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0140[255]!).singletonWord<(rawFrame00Block0141[0]!).singletonWord
            have hs : rawFrame00Block0140.size=256 := beq_iff_eq.mp rawFrame00Block0140_size_checked
            have hh := of_decide_eq_true rawFrame00Block0141_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0141[255]!).singletonWord<(rawFrame00Block0142[0]!).singletonWord
            have hs : rawFrame00Block0141.size=256 := beq_iff_eq.mp rawFrame00Block0141_size_checked
            have hh := of_decide_eq_true rawFrame00Block0142_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0142[255]!).singletonWord<(rawFrame00Block0143[0]!).singletonWord
            have hs : rawFrame00Block0142.size=256 := beq_iff_eq.mp rawFrame00Block0142_size_checked
            have hh := of_decide_eq_true rawFrame00Block0143_boundary_checked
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
            change (rawFrame00Block0143[255]!).singletonWord<(rawFrame00Block0144[0]!).singletonWord
            have hs : rawFrame00Block0143.size=256 := beq_iff_eq.mp rawFrame00Block0143_size_checked
            have hh := of_decide_eq_true rawFrame00Block0144_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0144[255]!).singletonWord<(rawFrame00Block0145[0]!).singletonWord
            have hs : rawFrame00Block0144.size=256 := beq_iff_eq.mp rawFrame00Block0144_size_checked
            have hh := of_decide_eq_true rawFrame00Block0145_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0145[255]!).singletonWord<(rawFrame00Block0146[0]!).singletonWord
            have hs : rawFrame00Block0145.size=256 := beq_iff_eq.mp rawFrame00Block0145_size_checked
            have hh := of_decide_eq_true rawFrame00Block0146_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0146[255]!).singletonWord<(rawFrame00Block0147[0]!).singletonWord
            have hs : rawFrame00Block0146.size=256 := beq_iff_eq.mp rawFrame00Block0146_size_checked
            have hh := of_decide_eq_true rawFrame00Block0147_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0147[255]!).singletonWord<(rawFrame00Block0148[0]!).singletonWord
            have hs : rawFrame00Block0147.size=256 := beq_iff_eq.mp rawFrame00Block0147_size_checked
            have hh := of_decide_eq_true rawFrame00Block0148_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0148[255]!).singletonWord<(rawFrame00Block0149[0]!).singletonWord
            have hs : rawFrame00Block0148.size=256 := beq_iff_eq.mp rawFrame00Block0148_size_checked
            have hh := of_decide_eq_true rawFrame00Block0149_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0149[255]!).singletonWord<(rawFrame00Block0150[0]!).singletonWord
            have hs : rawFrame00Block0149.size=256 := beq_iff_eq.mp rawFrame00Block0149_size_checked
            have hh := of_decide_eq_true rawFrame00Block0150_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0150[255]!).singletonWord<(rawFrame00Block0151[0]!).singletonWord
            have hs : rawFrame00Block0150.size=256 := beq_iff_eq.mp rawFrame00Block0150_size_checked
            have hh := of_decide_eq_true rawFrame00Block0151_boundary_checked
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
            change (rawFrame00Block0151[255]!).singletonWord<(rawFrame00Block0152[0]!).singletonWord
            have hs : rawFrame00Block0151.size=256 := beq_iff_eq.mp rawFrame00Block0151_size_checked
            have hh := of_decide_eq_true rawFrame00Block0152_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0152[255]!).singletonWord<(rawFrame00Block0153[0]!).singletonWord
            have hs : rawFrame00Block0152.size=256 := beq_iff_eq.mp rawFrame00Block0152_size_checked
            have hh := of_decide_eq_true rawFrame00Block0153_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0153[255]!).singletonWord<(rawFrame00Block0154[0]!).singletonWord
            have hs : rawFrame00Block0153.size=256 := beq_iff_eq.mp rawFrame00Block0153_size_checked
            have hh := of_decide_eq_true rawFrame00Block0154_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0154[255]!).singletonWord<(rawFrame00Block0155[0]!).singletonWord
            have hs : rawFrame00Block0154.size=256 := beq_iff_eq.mp rawFrame00Block0154_size_checked
            have hh := of_decide_eq_true rawFrame00Block0155_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0155[255]!).singletonWord<(rawFrame00Block0156[0]!).singletonWord
            have hs : rawFrame00Block0155.size=256 := beq_iff_eq.mp rawFrame00Block0155_size_checked
            have hh := of_decide_eq_true rawFrame00Block0156_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0156[255]!).singletonWord<(rawFrame00Block0157[0]!).singletonWord
            have hs : rawFrame00Block0156.size=256 := beq_iff_eq.mp rawFrame00Block0156_size_checked
            have hh := of_decide_eq_true rawFrame00Block0157_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0157[255]!).singletonWord<(rawFrame00Block0158[0]!).singletonWord
            have hs : rawFrame00Block0157.size=256 := beq_iff_eq.mp rawFrame00Block0157_size_checked
            have hh := of_decide_eq_true rawFrame00Block0158_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0158[255]!).singletonWord<(rawFrame00Block0159[0]!).singletonWord
            have hs : rawFrame00Block0158.size=256 := beq_iff_eq.mp rawFrame00Block0158_size_checked
            have hh := of_decide_eq_true rawFrame00Block0159_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00004_checked
#print axioms RawPart00004_size
#print axioms RawPart00004_boundary

end TanukiP62.RawSyndromeCover.CertificateData
