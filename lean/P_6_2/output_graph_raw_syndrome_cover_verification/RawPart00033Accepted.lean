import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00033Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part033Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part032Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00033_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00033Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1056=true
              exact rawFrame00Block1056_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1057=true
              exact rawFrame00Block1057_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1058=true
              exact rawFrame00Block1058_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1059=true
              exact rawFrame00Block1059_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1060=true
              exact rawFrame00Block1060_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1061=true
              exact rawFrame00Block1061_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1062=true
              exact rawFrame00Block1062_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1063=true
              exact rawFrame00Block1063_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1064=true
              exact rawFrame00Block1064_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1065=true
              exact rawFrame00Block1065_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1066=true
              exact rawFrame00Block1066_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1067=true
              exact rawFrame00Block1067_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1068=true
              exact rawFrame00Block1068_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1069=true
              exact rawFrame00Block1069_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1070=true
              exact rawFrame00Block1070_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1071=true
              exact rawFrame00Block1071_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1072=true
              exact rawFrame00Block1072_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1073=true
              exact rawFrame00Block1073_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1074=true
              exact rawFrame00Block1074_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1075=true
              exact rawFrame00Block1075_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1076=true
              exact rawFrame00Block1076_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1077=true
              exact rawFrame00Block1077_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1078=true
              exact rawFrame00Block1078_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1079=true
              exact rawFrame00Block1079_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1080=true
              exact rawFrame00Block1080_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1081=true
              exact rawFrame00Block1081_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1082=true
              exact rawFrame00Block1082_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1083=true
              exact rawFrame00Block1083_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1084=true
              exact rawFrame00Block1084_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1085=true
              exact rawFrame00Block1085_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1086=true
              exact rawFrame00Block1086_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1087=true
              exact rawFrame00Block1087_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00033Lookup b)=true
    rw [show rawPart00033Lookup b=#[] by simp only [rawPart00033Lookup,if_neg hc]]
    rfl

theorem RawPart00033_size (b : Nat) (hb : b<32) : (rawPart00033Lookup b).size=min 256 (1562275-256*(1056+b)) := by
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
              change rawFrame00Block1056.size=min 256 (1562275-256*(1056+0))
              have he : min 256 (1562275-256*(1056+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1056_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1057.size=min 256 (1562275-256*(1056+1))
              have he : min 256 (1562275-256*(1056+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1057_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1058.size=min 256 (1562275-256*(1056+2))
              have he : min 256 (1562275-256*(1056+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1058_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1059.size=min 256 (1562275-256*(1056+3))
              have he : min 256 (1562275-256*(1056+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1059_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1060.size=min 256 (1562275-256*(1056+4))
              have he : min 256 (1562275-256*(1056+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1060_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1061.size=min 256 (1562275-256*(1056+5))
              have he : min 256 (1562275-256*(1056+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1061_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1062.size=min 256 (1562275-256*(1056+6))
              have he : min 256 (1562275-256*(1056+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1062_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1063.size=min 256 (1562275-256*(1056+7))
              have he : min 256 (1562275-256*(1056+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1063_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1064.size=min 256 (1562275-256*(1056+8))
              have he : min 256 (1562275-256*(1056+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1064_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1065.size=min 256 (1562275-256*(1056+9))
              have he : min 256 (1562275-256*(1056+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1065_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1066.size=min 256 (1562275-256*(1056+10))
              have he : min 256 (1562275-256*(1056+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1066_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1067.size=min 256 (1562275-256*(1056+11))
              have he : min 256 (1562275-256*(1056+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1067_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1068.size=min 256 (1562275-256*(1056+12))
              have he : min 256 (1562275-256*(1056+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1068_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1069.size=min 256 (1562275-256*(1056+13))
              have he : min 256 (1562275-256*(1056+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1069_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1070.size=min 256 (1562275-256*(1056+14))
              have he : min 256 (1562275-256*(1056+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1070_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1071.size=min 256 (1562275-256*(1056+15))
              have he : min 256 (1562275-256*(1056+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1071_size_checked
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
              change rawFrame00Block1072.size=min 256 (1562275-256*(1056+16))
              have he : min 256 (1562275-256*(1056+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1072_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1073.size=min 256 (1562275-256*(1056+17))
              have he : min 256 (1562275-256*(1056+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1073_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1074.size=min 256 (1562275-256*(1056+18))
              have he : min 256 (1562275-256*(1056+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1074_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1075.size=min 256 (1562275-256*(1056+19))
              have he : min 256 (1562275-256*(1056+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1075_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1076.size=min 256 (1562275-256*(1056+20))
              have he : min 256 (1562275-256*(1056+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1076_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1077.size=min 256 (1562275-256*(1056+21))
              have he : min 256 (1562275-256*(1056+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1077_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1078.size=min 256 (1562275-256*(1056+22))
              have he : min 256 (1562275-256*(1056+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1078_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1079.size=min 256 (1562275-256*(1056+23))
              have he : min 256 (1562275-256*(1056+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1079_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1080.size=min 256 (1562275-256*(1056+24))
              have he : min 256 (1562275-256*(1056+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1080_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1081.size=min 256 (1562275-256*(1056+25))
              have he : min 256 (1562275-256*(1056+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1081_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1082.size=min 256 (1562275-256*(1056+26))
              have he : min 256 (1562275-256*(1056+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1082_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1083.size=min 256 (1562275-256*(1056+27))
              have he : min 256 (1562275-256*(1056+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1083_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1084.size=min 256 (1562275-256*(1056+28))
              have he : min 256 (1562275-256*(1056+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1084_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1085.size=min 256 (1562275-256*(1056+29))
              have he : min 256 (1562275-256*(1056+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1085_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1086.size=min 256 (1562275-256*(1056+30))
              have he : min 256 (1562275-256*(1056+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1086_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1087.size=min 256 (1562275-256*(1056+31))
              have he : min 256 (1562275-256*(1056+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1087_size_checked
  ·
    have he : 1562275≤256*(1056+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00033Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00033_boundary (b : Nat) (hb : b<32) (hpos : 0<1056+b) (hactive : 256*(1056+b)<1562275) :
    ((if b=0 then rawPart00033Previous else rawPart00033Lookup (b-1))[255]!).singletonWord <
      ((rawPart00033Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1055[255]!).singletonWord<(rawFrame00Block1056[0]!).singletonWord
            have hs : rawFrame00Block1055.size=256 := beq_iff_eq.mp rawFrame00Block1055_size_checked
            have hh := of_decide_eq_true rawFrame00Block1056_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1056[255]!).singletonWord<(rawFrame00Block1057[0]!).singletonWord
            have hs : rawFrame00Block1056.size=256 := beq_iff_eq.mp rawFrame00Block1056_size_checked
            have hh := of_decide_eq_true rawFrame00Block1057_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1057[255]!).singletonWord<(rawFrame00Block1058[0]!).singletonWord
            have hs : rawFrame00Block1057.size=256 := beq_iff_eq.mp rawFrame00Block1057_size_checked
            have hh := of_decide_eq_true rawFrame00Block1058_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1058[255]!).singletonWord<(rawFrame00Block1059[0]!).singletonWord
            have hs : rawFrame00Block1058.size=256 := beq_iff_eq.mp rawFrame00Block1058_size_checked
            have hh := of_decide_eq_true rawFrame00Block1059_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1059[255]!).singletonWord<(rawFrame00Block1060[0]!).singletonWord
            have hs : rawFrame00Block1059.size=256 := beq_iff_eq.mp rawFrame00Block1059_size_checked
            have hh := of_decide_eq_true rawFrame00Block1060_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1060[255]!).singletonWord<(rawFrame00Block1061[0]!).singletonWord
            have hs : rawFrame00Block1060.size=256 := beq_iff_eq.mp rawFrame00Block1060_size_checked
            have hh := of_decide_eq_true rawFrame00Block1061_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1061[255]!).singletonWord<(rawFrame00Block1062[0]!).singletonWord
            have hs : rawFrame00Block1061.size=256 := beq_iff_eq.mp rawFrame00Block1061_size_checked
            have hh := of_decide_eq_true rawFrame00Block1062_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1062[255]!).singletonWord<(rawFrame00Block1063[0]!).singletonWord
            have hs : rawFrame00Block1062.size=256 := beq_iff_eq.mp rawFrame00Block1062_size_checked
            have hh := of_decide_eq_true rawFrame00Block1063_boundary_checked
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
            change (rawFrame00Block1063[255]!).singletonWord<(rawFrame00Block1064[0]!).singletonWord
            have hs : rawFrame00Block1063.size=256 := beq_iff_eq.mp rawFrame00Block1063_size_checked
            have hh := of_decide_eq_true rawFrame00Block1064_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1064[255]!).singletonWord<(rawFrame00Block1065[0]!).singletonWord
            have hs : rawFrame00Block1064.size=256 := beq_iff_eq.mp rawFrame00Block1064_size_checked
            have hh := of_decide_eq_true rawFrame00Block1065_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1065[255]!).singletonWord<(rawFrame00Block1066[0]!).singletonWord
            have hs : rawFrame00Block1065.size=256 := beq_iff_eq.mp rawFrame00Block1065_size_checked
            have hh := of_decide_eq_true rawFrame00Block1066_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1066[255]!).singletonWord<(rawFrame00Block1067[0]!).singletonWord
            have hs : rawFrame00Block1066.size=256 := beq_iff_eq.mp rawFrame00Block1066_size_checked
            have hh := of_decide_eq_true rawFrame00Block1067_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1067[255]!).singletonWord<(rawFrame00Block1068[0]!).singletonWord
            have hs : rawFrame00Block1067.size=256 := beq_iff_eq.mp rawFrame00Block1067_size_checked
            have hh := of_decide_eq_true rawFrame00Block1068_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1068[255]!).singletonWord<(rawFrame00Block1069[0]!).singletonWord
            have hs : rawFrame00Block1068.size=256 := beq_iff_eq.mp rawFrame00Block1068_size_checked
            have hh := of_decide_eq_true rawFrame00Block1069_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1069[255]!).singletonWord<(rawFrame00Block1070[0]!).singletonWord
            have hs : rawFrame00Block1069.size=256 := beq_iff_eq.mp rawFrame00Block1069_size_checked
            have hh := of_decide_eq_true rawFrame00Block1070_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1070[255]!).singletonWord<(rawFrame00Block1071[0]!).singletonWord
            have hs : rawFrame00Block1070.size=256 := beq_iff_eq.mp rawFrame00Block1070_size_checked
            have hh := of_decide_eq_true rawFrame00Block1071_boundary_checked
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
            change (rawFrame00Block1071[255]!).singletonWord<(rawFrame00Block1072[0]!).singletonWord
            have hs : rawFrame00Block1071.size=256 := beq_iff_eq.mp rawFrame00Block1071_size_checked
            have hh := of_decide_eq_true rawFrame00Block1072_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1072[255]!).singletonWord<(rawFrame00Block1073[0]!).singletonWord
            have hs : rawFrame00Block1072.size=256 := beq_iff_eq.mp rawFrame00Block1072_size_checked
            have hh := of_decide_eq_true rawFrame00Block1073_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1073[255]!).singletonWord<(rawFrame00Block1074[0]!).singletonWord
            have hs : rawFrame00Block1073.size=256 := beq_iff_eq.mp rawFrame00Block1073_size_checked
            have hh := of_decide_eq_true rawFrame00Block1074_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1074[255]!).singletonWord<(rawFrame00Block1075[0]!).singletonWord
            have hs : rawFrame00Block1074.size=256 := beq_iff_eq.mp rawFrame00Block1074_size_checked
            have hh := of_decide_eq_true rawFrame00Block1075_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1075[255]!).singletonWord<(rawFrame00Block1076[0]!).singletonWord
            have hs : rawFrame00Block1075.size=256 := beq_iff_eq.mp rawFrame00Block1075_size_checked
            have hh := of_decide_eq_true rawFrame00Block1076_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1076[255]!).singletonWord<(rawFrame00Block1077[0]!).singletonWord
            have hs : rawFrame00Block1076.size=256 := beq_iff_eq.mp rawFrame00Block1076_size_checked
            have hh := of_decide_eq_true rawFrame00Block1077_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1077[255]!).singletonWord<(rawFrame00Block1078[0]!).singletonWord
            have hs : rawFrame00Block1077.size=256 := beq_iff_eq.mp rawFrame00Block1077_size_checked
            have hh := of_decide_eq_true rawFrame00Block1078_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1078[255]!).singletonWord<(rawFrame00Block1079[0]!).singletonWord
            have hs : rawFrame00Block1078.size=256 := beq_iff_eq.mp rawFrame00Block1078_size_checked
            have hh := of_decide_eq_true rawFrame00Block1079_boundary_checked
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
            change (rawFrame00Block1079[255]!).singletonWord<(rawFrame00Block1080[0]!).singletonWord
            have hs : rawFrame00Block1079.size=256 := beq_iff_eq.mp rawFrame00Block1079_size_checked
            have hh := of_decide_eq_true rawFrame00Block1080_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1080[255]!).singletonWord<(rawFrame00Block1081[0]!).singletonWord
            have hs : rawFrame00Block1080.size=256 := beq_iff_eq.mp rawFrame00Block1080_size_checked
            have hh := of_decide_eq_true rawFrame00Block1081_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1081[255]!).singletonWord<(rawFrame00Block1082[0]!).singletonWord
            have hs : rawFrame00Block1081.size=256 := beq_iff_eq.mp rawFrame00Block1081_size_checked
            have hh := of_decide_eq_true rawFrame00Block1082_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1082[255]!).singletonWord<(rawFrame00Block1083[0]!).singletonWord
            have hs : rawFrame00Block1082.size=256 := beq_iff_eq.mp rawFrame00Block1082_size_checked
            have hh := of_decide_eq_true rawFrame00Block1083_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1083[255]!).singletonWord<(rawFrame00Block1084[0]!).singletonWord
            have hs : rawFrame00Block1083.size=256 := beq_iff_eq.mp rawFrame00Block1083_size_checked
            have hh := of_decide_eq_true rawFrame00Block1084_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1084[255]!).singletonWord<(rawFrame00Block1085[0]!).singletonWord
            have hs : rawFrame00Block1084.size=256 := beq_iff_eq.mp rawFrame00Block1084_size_checked
            have hh := of_decide_eq_true rawFrame00Block1085_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1085[255]!).singletonWord<(rawFrame00Block1086[0]!).singletonWord
            have hs : rawFrame00Block1085.size=256 := beq_iff_eq.mp rawFrame00Block1085_size_checked
            have hh := of_decide_eq_true rawFrame00Block1086_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1086[255]!).singletonWord<(rawFrame00Block1087[0]!).singletonWord
            have hs : rawFrame00Block1086.size=256 := beq_iff_eq.mp rawFrame00Block1086_size_checked
            have hh := of_decide_eq_true rawFrame00Block1087_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00033_checked
#print axioms RawPart00033_size
#print axioms RawPart00033_boundary

end TanukiP62.RawSyndromeCover.CertificateData
