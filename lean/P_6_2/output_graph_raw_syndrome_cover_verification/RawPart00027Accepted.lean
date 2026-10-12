import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00027Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part027Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part026Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00027_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00027Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0864=true
              exact rawFrame00Block0864_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0865=true
              exact rawFrame00Block0865_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0866=true
              exact rawFrame00Block0866_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0867=true
              exact rawFrame00Block0867_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0868=true
              exact rawFrame00Block0868_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0869=true
              exact rawFrame00Block0869_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0870=true
              exact rawFrame00Block0870_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0871=true
              exact rawFrame00Block0871_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0872=true
              exact rawFrame00Block0872_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0873=true
              exact rawFrame00Block0873_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0874=true
              exact rawFrame00Block0874_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0875=true
              exact rawFrame00Block0875_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0876=true
              exact rawFrame00Block0876_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0877=true
              exact rawFrame00Block0877_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0878=true
              exact rawFrame00Block0878_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0879=true
              exact rawFrame00Block0879_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0880=true
              exact rawFrame00Block0880_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0881=true
              exact rawFrame00Block0881_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0882=true
              exact rawFrame00Block0882_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0883=true
              exact rawFrame00Block0883_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0884=true
              exact rawFrame00Block0884_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0885=true
              exact rawFrame00Block0885_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0886=true
              exact rawFrame00Block0886_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0887=true
              exact rawFrame00Block0887_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0888=true
              exact rawFrame00Block0888_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0889=true
              exact rawFrame00Block0889_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0890=true
              exact rawFrame00Block0890_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0891=true
              exact rawFrame00Block0891_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0892=true
              exact rawFrame00Block0892_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0893=true
              exact rawFrame00Block0893_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0894=true
              exact rawFrame00Block0894_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0895=true
              exact rawFrame00Block0895_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00027Lookup b)=true
    rw [show rawPart00027Lookup b=#[] by simp only [rawPart00027Lookup,if_neg hc]]
    rfl

theorem RawPart00027_size (b : Nat) (hb : b<32) : (rawPart00027Lookup b).size=min 256 (1562275-256*(864+b)) := by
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
              change rawFrame00Block0864.size=min 256 (1562275-256*(864+0))
              have he : min 256 (1562275-256*(864+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0864_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0865.size=min 256 (1562275-256*(864+1))
              have he : min 256 (1562275-256*(864+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0865_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0866.size=min 256 (1562275-256*(864+2))
              have he : min 256 (1562275-256*(864+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0866_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0867.size=min 256 (1562275-256*(864+3))
              have he : min 256 (1562275-256*(864+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0867_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0868.size=min 256 (1562275-256*(864+4))
              have he : min 256 (1562275-256*(864+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0868_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0869.size=min 256 (1562275-256*(864+5))
              have he : min 256 (1562275-256*(864+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0869_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0870.size=min 256 (1562275-256*(864+6))
              have he : min 256 (1562275-256*(864+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0870_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0871.size=min 256 (1562275-256*(864+7))
              have he : min 256 (1562275-256*(864+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0871_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0872.size=min 256 (1562275-256*(864+8))
              have he : min 256 (1562275-256*(864+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0872_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0873.size=min 256 (1562275-256*(864+9))
              have he : min 256 (1562275-256*(864+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0873_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0874.size=min 256 (1562275-256*(864+10))
              have he : min 256 (1562275-256*(864+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0874_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0875.size=min 256 (1562275-256*(864+11))
              have he : min 256 (1562275-256*(864+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0875_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0876.size=min 256 (1562275-256*(864+12))
              have he : min 256 (1562275-256*(864+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0876_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0877.size=min 256 (1562275-256*(864+13))
              have he : min 256 (1562275-256*(864+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0877_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0878.size=min 256 (1562275-256*(864+14))
              have he : min 256 (1562275-256*(864+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0878_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0879.size=min 256 (1562275-256*(864+15))
              have he : min 256 (1562275-256*(864+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0879_size_checked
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
              change rawFrame00Block0880.size=min 256 (1562275-256*(864+16))
              have he : min 256 (1562275-256*(864+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0880_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0881.size=min 256 (1562275-256*(864+17))
              have he : min 256 (1562275-256*(864+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0881_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0882.size=min 256 (1562275-256*(864+18))
              have he : min 256 (1562275-256*(864+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0882_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0883.size=min 256 (1562275-256*(864+19))
              have he : min 256 (1562275-256*(864+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0883_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0884.size=min 256 (1562275-256*(864+20))
              have he : min 256 (1562275-256*(864+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0884_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0885.size=min 256 (1562275-256*(864+21))
              have he : min 256 (1562275-256*(864+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0885_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0886.size=min 256 (1562275-256*(864+22))
              have he : min 256 (1562275-256*(864+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0886_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0887.size=min 256 (1562275-256*(864+23))
              have he : min 256 (1562275-256*(864+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0887_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0888.size=min 256 (1562275-256*(864+24))
              have he : min 256 (1562275-256*(864+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0888_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0889.size=min 256 (1562275-256*(864+25))
              have he : min 256 (1562275-256*(864+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0889_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0890.size=min 256 (1562275-256*(864+26))
              have he : min 256 (1562275-256*(864+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0890_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0891.size=min 256 (1562275-256*(864+27))
              have he : min 256 (1562275-256*(864+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0891_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0892.size=min 256 (1562275-256*(864+28))
              have he : min 256 (1562275-256*(864+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0892_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0893.size=min 256 (1562275-256*(864+29))
              have he : min 256 (1562275-256*(864+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0893_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0894.size=min 256 (1562275-256*(864+30))
              have he : min 256 (1562275-256*(864+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0894_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0895.size=min 256 (1562275-256*(864+31))
              have he : min 256 (1562275-256*(864+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0895_size_checked
  ·
    have he : 1562275≤256*(864+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00027Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00027_boundary (b : Nat) (hb : b<32) (hpos : 0<864+b) (hactive : 256*(864+b)<1562275) :
    ((if b=0 then rawPart00027Previous else rawPart00027Lookup (b-1))[255]!).singletonWord <
      ((rawPart00027Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0863[255]!).singletonWord<(rawFrame00Block0864[0]!).singletonWord
            have hs : rawFrame00Block0863.size=256 := beq_iff_eq.mp rawFrame00Block0863_size_checked
            have hh := of_decide_eq_true rawFrame00Block0864_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0864[255]!).singletonWord<(rawFrame00Block0865[0]!).singletonWord
            have hs : rawFrame00Block0864.size=256 := beq_iff_eq.mp rawFrame00Block0864_size_checked
            have hh := of_decide_eq_true rawFrame00Block0865_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0865[255]!).singletonWord<(rawFrame00Block0866[0]!).singletonWord
            have hs : rawFrame00Block0865.size=256 := beq_iff_eq.mp rawFrame00Block0865_size_checked
            have hh := of_decide_eq_true rawFrame00Block0866_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0866[255]!).singletonWord<(rawFrame00Block0867[0]!).singletonWord
            have hs : rawFrame00Block0866.size=256 := beq_iff_eq.mp rawFrame00Block0866_size_checked
            have hh := of_decide_eq_true rawFrame00Block0867_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0867[255]!).singletonWord<(rawFrame00Block0868[0]!).singletonWord
            have hs : rawFrame00Block0867.size=256 := beq_iff_eq.mp rawFrame00Block0867_size_checked
            have hh := of_decide_eq_true rawFrame00Block0868_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0868[255]!).singletonWord<(rawFrame00Block0869[0]!).singletonWord
            have hs : rawFrame00Block0868.size=256 := beq_iff_eq.mp rawFrame00Block0868_size_checked
            have hh := of_decide_eq_true rawFrame00Block0869_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0869[255]!).singletonWord<(rawFrame00Block0870[0]!).singletonWord
            have hs : rawFrame00Block0869.size=256 := beq_iff_eq.mp rawFrame00Block0869_size_checked
            have hh := of_decide_eq_true rawFrame00Block0870_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0870[255]!).singletonWord<(rawFrame00Block0871[0]!).singletonWord
            have hs : rawFrame00Block0870.size=256 := beq_iff_eq.mp rawFrame00Block0870_size_checked
            have hh := of_decide_eq_true rawFrame00Block0871_boundary_checked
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
            change (rawFrame00Block0871[255]!).singletonWord<(rawFrame00Block0872[0]!).singletonWord
            have hs : rawFrame00Block0871.size=256 := beq_iff_eq.mp rawFrame00Block0871_size_checked
            have hh := of_decide_eq_true rawFrame00Block0872_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0872[255]!).singletonWord<(rawFrame00Block0873[0]!).singletonWord
            have hs : rawFrame00Block0872.size=256 := beq_iff_eq.mp rawFrame00Block0872_size_checked
            have hh := of_decide_eq_true rawFrame00Block0873_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0873[255]!).singletonWord<(rawFrame00Block0874[0]!).singletonWord
            have hs : rawFrame00Block0873.size=256 := beq_iff_eq.mp rawFrame00Block0873_size_checked
            have hh := of_decide_eq_true rawFrame00Block0874_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0874[255]!).singletonWord<(rawFrame00Block0875[0]!).singletonWord
            have hs : rawFrame00Block0874.size=256 := beq_iff_eq.mp rawFrame00Block0874_size_checked
            have hh := of_decide_eq_true rawFrame00Block0875_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0875[255]!).singletonWord<(rawFrame00Block0876[0]!).singletonWord
            have hs : rawFrame00Block0875.size=256 := beq_iff_eq.mp rawFrame00Block0875_size_checked
            have hh := of_decide_eq_true rawFrame00Block0876_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0876[255]!).singletonWord<(rawFrame00Block0877[0]!).singletonWord
            have hs : rawFrame00Block0876.size=256 := beq_iff_eq.mp rawFrame00Block0876_size_checked
            have hh := of_decide_eq_true rawFrame00Block0877_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0877[255]!).singletonWord<(rawFrame00Block0878[0]!).singletonWord
            have hs : rawFrame00Block0877.size=256 := beq_iff_eq.mp rawFrame00Block0877_size_checked
            have hh := of_decide_eq_true rawFrame00Block0878_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0878[255]!).singletonWord<(rawFrame00Block0879[0]!).singletonWord
            have hs : rawFrame00Block0878.size=256 := beq_iff_eq.mp rawFrame00Block0878_size_checked
            have hh := of_decide_eq_true rawFrame00Block0879_boundary_checked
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
            change (rawFrame00Block0879[255]!).singletonWord<(rawFrame00Block0880[0]!).singletonWord
            have hs : rawFrame00Block0879.size=256 := beq_iff_eq.mp rawFrame00Block0879_size_checked
            have hh := of_decide_eq_true rawFrame00Block0880_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0880[255]!).singletonWord<(rawFrame00Block0881[0]!).singletonWord
            have hs : rawFrame00Block0880.size=256 := beq_iff_eq.mp rawFrame00Block0880_size_checked
            have hh := of_decide_eq_true rawFrame00Block0881_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0881[255]!).singletonWord<(rawFrame00Block0882[0]!).singletonWord
            have hs : rawFrame00Block0881.size=256 := beq_iff_eq.mp rawFrame00Block0881_size_checked
            have hh := of_decide_eq_true rawFrame00Block0882_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0882[255]!).singletonWord<(rawFrame00Block0883[0]!).singletonWord
            have hs : rawFrame00Block0882.size=256 := beq_iff_eq.mp rawFrame00Block0882_size_checked
            have hh := of_decide_eq_true rawFrame00Block0883_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0883[255]!).singletonWord<(rawFrame00Block0884[0]!).singletonWord
            have hs : rawFrame00Block0883.size=256 := beq_iff_eq.mp rawFrame00Block0883_size_checked
            have hh := of_decide_eq_true rawFrame00Block0884_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0884[255]!).singletonWord<(rawFrame00Block0885[0]!).singletonWord
            have hs : rawFrame00Block0884.size=256 := beq_iff_eq.mp rawFrame00Block0884_size_checked
            have hh := of_decide_eq_true rawFrame00Block0885_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0885[255]!).singletonWord<(rawFrame00Block0886[0]!).singletonWord
            have hs : rawFrame00Block0885.size=256 := beq_iff_eq.mp rawFrame00Block0885_size_checked
            have hh := of_decide_eq_true rawFrame00Block0886_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0886[255]!).singletonWord<(rawFrame00Block0887[0]!).singletonWord
            have hs : rawFrame00Block0886.size=256 := beq_iff_eq.mp rawFrame00Block0886_size_checked
            have hh := of_decide_eq_true rawFrame00Block0887_boundary_checked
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
            change (rawFrame00Block0887[255]!).singletonWord<(rawFrame00Block0888[0]!).singletonWord
            have hs : rawFrame00Block0887.size=256 := beq_iff_eq.mp rawFrame00Block0887_size_checked
            have hh := of_decide_eq_true rawFrame00Block0888_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0888[255]!).singletonWord<(rawFrame00Block0889[0]!).singletonWord
            have hs : rawFrame00Block0888.size=256 := beq_iff_eq.mp rawFrame00Block0888_size_checked
            have hh := of_decide_eq_true rawFrame00Block0889_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0889[255]!).singletonWord<(rawFrame00Block0890[0]!).singletonWord
            have hs : rawFrame00Block0889.size=256 := beq_iff_eq.mp rawFrame00Block0889_size_checked
            have hh := of_decide_eq_true rawFrame00Block0890_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0890[255]!).singletonWord<(rawFrame00Block0891[0]!).singletonWord
            have hs : rawFrame00Block0890.size=256 := beq_iff_eq.mp rawFrame00Block0890_size_checked
            have hh := of_decide_eq_true rawFrame00Block0891_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0891[255]!).singletonWord<(rawFrame00Block0892[0]!).singletonWord
            have hs : rawFrame00Block0891.size=256 := beq_iff_eq.mp rawFrame00Block0891_size_checked
            have hh := of_decide_eq_true rawFrame00Block0892_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0892[255]!).singletonWord<(rawFrame00Block0893[0]!).singletonWord
            have hs : rawFrame00Block0892.size=256 := beq_iff_eq.mp rawFrame00Block0892_size_checked
            have hh := of_decide_eq_true rawFrame00Block0893_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0893[255]!).singletonWord<(rawFrame00Block0894[0]!).singletonWord
            have hs : rawFrame00Block0893.size=256 := beq_iff_eq.mp rawFrame00Block0893_size_checked
            have hh := of_decide_eq_true rawFrame00Block0894_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0894[255]!).singletonWord<(rawFrame00Block0895[0]!).singletonWord
            have hs : rawFrame00Block0894.size=256 := beq_iff_eq.mp rawFrame00Block0894_size_checked
            have hh := of_decide_eq_true rawFrame00Block0895_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00027_checked
#print axioms RawPart00027_size
#print axioms RawPart00027_boundary

end TanukiP62.RawSyndromeCover.CertificateData
