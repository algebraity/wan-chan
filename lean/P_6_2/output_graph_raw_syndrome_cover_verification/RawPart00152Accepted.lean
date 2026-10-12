import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00152Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part152Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part151Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00152_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00152Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4864=true
              exact rawFrame00Block4864_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4865=true
              exact rawFrame00Block4865_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4866=true
              exact rawFrame00Block4866_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4867=true
              exact rawFrame00Block4867_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4868=true
              exact rawFrame00Block4868_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4869=true
              exact rawFrame00Block4869_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4870=true
              exact rawFrame00Block4870_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4871=true
              exact rawFrame00Block4871_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4872=true
              exact rawFrame00Block4872_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4873=true
              exact rawFrame00Block4873_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4874=true
              exact rawFrame00Block4874_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4875=true
              exact rawFrame00Block4875_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4876=true
              exact rawFrame00Block4876_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4877=true
              exact rawFrame00Block4877_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4878=true
              exact rawFrame00Block4878_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4879=true
              exact rawFrame00Block4879_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4880=true
              exact rawFrame00Block4880_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4881=true
              exact rawFrame00Block4881_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4882=true
              exact rawFrame00Block4882_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4883=true
              exact rawFrame00Block4883_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4884=true
              exact rawFrame00Block4884_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4885=true
              exact rawFrame00Block4885_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4886=true
              exact rawFrame00Block4886_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4887=true
              exact rawFrame00Block4887_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4888=true
              exact rawFrame00Block4888_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4889=true
              exact rawFrame00Block4889_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4890=true
              exact rawFrame00Block4890_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4891=true
              exact rawFrame00Block4891_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4892=true
              exact rawFrame00Block4892_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4893=true
              exact rawFrame00Block4893_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4894=true
              exact rawFrame00Block4894_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4895=true
              exact rawFrame00Block4895_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00152Lookup b)=true
    rw [show rawPart00152Lookup b=#[] by simp only [rawPart00152Lookup,if_neg hc]]
    rfl

theorem RawPart00152_size (b : Nat) (hb : b<32) : (rawPart00152Lookup b).size=min 256 (1562275-256*(4864+b)) := by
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
              change rawFrame00Block4864.size=min 256 (1562275-256*(4864+0))
              have he : min 256 (1562275-256*(4864+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4864_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4865.size=min 256 (1562275-256*(4864+1))
              have he : min 256 (1562275-256*(4864+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4865_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4866.size=min 256 (1562275-256*(4864+2))
              have he : min 256 (1562275-256*(4864+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4866_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4867.size=min 256 (1562275-256*(4864+3))
              have he : min 256 (1562275-256*(4864+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4867_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4868.size=min 256 (1562275-256*(4864+4))
              have he : min 256 (1562275-256*(4864+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4868_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4869.size=min 256 (1562275-256*(4864+5))
              have he : min 256 (1562275-256*(4864+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4869_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4870.size=min 256 (1562275-256*(4864+6))
              have he : min 256 (1562275-256*(4864+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4870_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4871.size=min 256 (1562275-256*(4864+7))
              have he : min 256 (1562275-256*(4864+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4871_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4872.size=min 256 (1562275-256*(4864+8))
              have he : min 256 (1562275-256*(4864+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4872_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4873.size=min 256 (1562275-256*(4864+9))
              have he : min 256 (1562275-256*(4864+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4873_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4874.size=min 256 (1562275-256*(4864+10))
              have he : min 256 (1562275-256*(4864+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4874_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4875.size=min 256 (1562275-256*(4864+11))
              have he : min 256 (1562275-256*(4864+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4875_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4876.size=min 256 (1562275-256*(4864+12))
              have he : min 256 (1562275-256*(4864+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4876_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4877.size=min 256 (1562275-256*(4864+13))
              have he : min 256 (1562275-256*(4864+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4877_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4878.size=min 256 (1562275-256*(4864+14))
              have he : min 256 (1562275-256*(4864+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4878_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4879.size=min 256 (1562275-256*(4864+15))
              have he : min 256 (1562275-256*(4864+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4879_size_checked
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
              change rawFrame00Block4880.size=min 256 (1562275-256*(4864+16))
              have he : min 256 (1562275-256*(4864+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4880_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4881.size=min 256 (1562275-256*(4864+17))
              have he : min 256 (1562275-256*(4864+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4881_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4882.size=min 256 (1562275-256*(4864+18))
              have he : min 256 (1562275-256*(4864+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4882_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4883.size=min 256 (1562275-256*(4864+19))
              have he : min 256 (1562275-256*(4864+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4883_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4884.size=min 256 (1562275-256*(4864+20))
              have he : min 256 (1562275-256*(4864+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4884_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4885.size=min 256 (1562275-256*(4864+21))
              have he : min 256 (1562275-256*(4864+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4885_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4886.size=min 256 (1562275-256*(4864+22))
              have he : min 256 (1562275-256*(4864+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4886_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4887.size=min 256 (1562275-256*(4864+23))
              have he : min 256 (1562275-256*(4864+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4887_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4888.size=min 256 (1562275-256*(4864+24))
              have he : min 256 (1562275-256*(4864+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4888_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4889.size=min 256 (1562275-256*(4864+25))
              have he : min 256 (1562275-256*(4864+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4889_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4890.size=min 256 (1562275-256*(4864+26))
              have he : min 256 (1562275-256*(4864+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4890_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4891.size=min 256 (1562275-256*(4864+27))
              have he : min 256 (1562275-256*(4864+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4891_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4892.size=min 256 (1562275-256*(4864+28))
              have he : min 256 (1562275-256*(4864+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4892_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4893.size=min 256 (1562275-256*(4864+29))
              have he : min 256 (1562275-256*(4864+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4893_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4894.size=min 256 (1562275-256*(4864+30))
              have he : min 256 (1562275-256*(4864+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4894_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4895.size=min 256 (1562275-256*(4864+31))
              have he : min 256 (1562275-256*(4864+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4895_size_checked
  ·
    have he : 1562275≤256*(4864+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00152Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00152_boundary (b : Nat) (hb : b<32) (hpos : 0<4864+b) (hactive : 256*(4864+b)<1562275) :
    ((if b=0 then rawPart00152Previous else rawPart00152Lookup (b-1))[255]!).singletonWord <
      ((rawPart00152Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4863[255]!).singletonWord<(rawFrame00Block4864[0]!).singletonWord
            have hs : rawFrame00Block4863.size=256 := beq_iff_eq.mp rawFrame00Block4863_size_checked
            have hh := of_decide_eq_true rawFrame00Block4864_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4864[255]!).singletonWord<(rawFrame00Block4865[0]!).singletonWord
            have hs : rawFrame00Block4864.size=256 := beq_iff_eq.mp rawFrame00Block4864_size_checked
            have hh := of_decide_eq_true rawFrame00Block4865_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4865[255]!).singletonWord<(rawFrame00Block4866[0]!).singletonWord
            have hs : rawFrame00Block4865.size=256 := beq_iff_eq.mp rawFrame00Block4865_size_checked
            have hh := of_decide_eq_true rawFrame00Block4866_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4866[255]!).singletonWord<(rawFrame00Block4867[0]!).singletonWord
            have hs : rawFrame00Block4866.size=256 := beq_iff_eq.mp rawFrame00Block4866_size_checked
            have hh := of_decide_eq_true rawFrame00Block4867_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4867[255]!).singletonWord<(rawFrame00Block4868[0]!).singletonWord
            have hs : rawFrame00Block4867.size=256 := beq_iff_eq.mp rawFrame00Block4867_size_checked
            have hh := of_decide_eq_true rawFrame00Block4868_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4868[255]!).singletonWord<(rawFrame00Block4869[0]!).singletonWord
            have hs : rawFrame00Block4868.size=256 := beq_iff_eq.mp rawFrame00Block4868_size_checked
            have hh := of_decide_eq_true rawFrame00Block4869_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4869[255]!).singletonWord<(rawFrame00Block4870[0]!).singletonWord
            have hs : rawFrame00Block4869.size=256 := beq_iff_eq.mp rawFrame00Block4869_size_checked
            have hh := of_decide_eq_true rawFrame00Block4870_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4870[255]!).singletonWord<(rawFrame00Block4871[0]!).singletonWord
            have hs : rawFrame00Block4870.size=256 := beq_iff_eq.mp rawFrame00Block4870_size_checked
            have hh := of_decide_eq_true rawFrame00Block4871_boundary_checked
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
            change (rawFrame00Block4871[255]!).singletonWord<(rawFrame00Block4872[0]!).singletonWord
            have hs : rawFrame00Block4871.size=256 := beq_iff_eq.mp rawFrame00Block4871_size_checked
            have hh := of_decide_eq_true rawFrame00Block4872_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4872[255]!).singletonWord<(rawFrame00Block4873[0]!).singletonWord
            have hs : rawFrame00Block4872.size=256 := beq_iff_eq.mp rawFrame00Block4872_size_checked
            have hh := of_decide_eq_true rawFrame00Block4873_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4873[255]!).singletonWord<(rawFrame00Block4874[0]!).singletonWord
            have hs : rawFrame00Block4873.size=256 := beq_iff_eq.mp rawFrame00Block4873_size_checked
            have hh := of_decide_eq_true rawFrame00Block4874_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4874[255]!).singletonWord<(rawFrame00Block4875[0]!).singletonWord
            have hs : rawFrame00Block4874.size=256 := beq_iff_eq.mp rawFrame00Block4874_size_checked
            have hh := of_decide_eq_true rawFrame00Block4875_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4875[255]!).singletonWord<(rawFrame00Block4876[0]!).singletonWord
            have hs : rawFrame00Block4875.size=256 := beq_iff_eq.mp rawFrame00Block4875_size_checked
            have hh := of_decide_eq_true rawFrame00Block4876_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4876[255]!).singletonWord<(rawFrame00Block4877[0]!).singletonWord
            have hs : rawFrame00Block4876.size=256 := beq_iff_eq.mp rawFrame00Block4876_size_checked
            have hh := of_decide_eq_true rawFrame00Block4877_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4877[255]!).singletonWord<(rawFrame00Block4878[0]!).singletonWord
            have hs : rawFrame00Block4877.size=256 := beq_iff_eq.mp rawFrame00Block4877_size_checked
            have hh := of_decide_eq_true rawFrame00Block4878_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4878[255]!).singletonWord<(rawFrame00Block4879[0]!).singletonWord
            have hs : rawFrame00Block4878.size=256 := beq_iff_eq.mp rawFrame00Block4878_size_checked
            have hh := of_decide_eq_true rawFrame00Block4879_boundary_checked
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
            change (rawFrame00Block4879[255]!).singletonWord<(rawFrame00Block4880[0]!).singletonWord
            have hs : rawFrame00Block4879.size=256 := beq_iff_eq.mp rawFrame00Block4879_size_checked
            have hh := of_decide_eq_true rawFrame00Block4880_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4880[255]!).singletonWord<(rawFrame00Block4881[0]!).singletonWord
            have hs : rawFrame00Block4880.size=256 := beq_iff_eq.mp rawFrame00Block4880_size_checked
            have hh := of_decide_eq_true rawFrame00Block4881_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4881[255]!).singletonWord<(rawFrame00Block4882[0]!).singletonWord
            have hs : rawFrame00Block4881.size=256 := beq_iff_eq.mp rawFrame00Block4881_size_checked
            have hh := of_decide_eq_true rawFrame00Block4882_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4882[255]!).singletonWord<(rawFrame00Block4883[0]!).singletonWord
            have hs : rawFrame00Block4882.size=256 := beq_iff_eq.mp rawFrame00Block4882_size_checked
            have hh := of_decide_eq_true rawFrame00Block4883_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4883[255]!).singletonWord<(rawFrame00Block4884[0]!).singletonWord
            have hs : rawFrame00Block4883.size=256 := beq_iff_eq.mp rawFrame00Block4883_size_checked
            have hh := of_decide_eq_true rawFrame00Block4884_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4884[255]!).singletonWord<(rawFrame00Block4885[0]!).singletonWord
            have hs : rawFrame00Block4884.size=256 := beq_iff_eq.mp rawFrame00Block4884_size_checked
            have hh := of_decide_eq_true rawFrame00Block4885_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4885[255]!).singletonWord<(rawFrame00Block4886[0]!).singletonWord
            have hs : rawFrame00Block4885.size=256 := beq_iff_eq.mp rawFrame00Block4885_size_checked
            have hh := of_decide_eq_true rawFrame00Block4886_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4886[255]!).singletonWord<(rawFrame00Block4887[0]!).singletonWord
            have hs : rawFrame00Block4886.size=256 := beq_iff_eq.mp rawFrame00Block4886_size_checked
            have hh := of_decide_eq_true rawFrame00Block4887_boundary_checked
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
            change (rawFrame00Block4887[255]!).singletonWord<(rawFrame00Block4888[0]!).singletonWord
            have hs : rawFrame00Block4887.size=256 := beq_iff_eq.mp rawFrame00Block4887_size_checked
            have hh := of_decide_eq_true rawFrame00Block4888_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4888[255]!).singletonWord<(rawFrame00Block4889[0]!).singletonWord
            have hs : rawFrame00Block4888.size=256 := beq_iff_eq.mp rawFrame00Block4888_size_checked
            have hh := of_decide_eq_true rawFrame00Block4889_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4889[255]!).singletonWord<(rawFrame00Block4890[0]!).singletonWord
            have hs : rawFrame00Block4889.size=256 := beq_iff_eq.mp rawFrame00Block4889_size_checked
            have hh := of_decide_eq_true rawFrame00Block4890_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4890[255]!).singletonWord<(rawFrame00Block4891[0]!).singletonWord
            have hs : rawFrame00Block4890.size=256 := beq_iff_eq.mp rawFrame00Block4890_size_checked
            have hh := of_decide_eq_true rawFrame00Block4891_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4891[255]!).singletonWord<(rawFrame00Block4892[0]!).singletonWord
            have hs : rawFrame00Block4891.size=256 := beq_iff_eq.mp rawFrame00Block4891_size_checked
            have hh := of_decide_eq_true rawFrame00Block4892_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4892[255]!).singletonWord<(rawFrame00Block4893[0]!).singletonWord
            have hs : rawFrame00Block4892.size=256 := beq_iff_eq.mp rawFrame00Block4892_size_checked
            have hh := of_decide_eq_true rawFrame00Block4893_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4893[255]!).singletonWord<(rawFrame00Block4894[0]!).singletonWord
            have hs : rawFrame00Block4893.size=256 := beq_iff_eq.mp rawFrame00Block4893_size_checked
            have hh := of_decide_eq_true rawFrame00Block4894_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4894[255]!).singletonWord<(rawFrame00Block4895[0]!).singletonWord
            have hs : rawFrame00Block4894.size=256 := beq_iff_eq.mp rawFrame00Block4894_size_checked
            have hh := of_decide_eq_true rawFrame00Block4895_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00152_checked
#print axioms RawPart00152_size
#print axioms RawPart00152_boundary

end TanukiP62.RawSyndromeCover.CertificateData
