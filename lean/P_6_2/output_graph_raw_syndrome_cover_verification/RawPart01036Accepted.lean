import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart01036Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part036Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part035Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart01036_checked (b : Nat) : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01036Lookup b)=true := by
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
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1152=true
              exact rawFrame01Block1152_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1153=true
              exact rawFrame01Block1153_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1154=true
              exact rawFrame01Block1154_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1155=true
              exact rawFrame01Block1155_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1156=true
              exact rawFrame01Block1156_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1157=true
              exact rawFrame01Block1157_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1158=true
              exact rawFrame01Block1158_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1159=true
              exact rawFrame01Block1159_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1160=true
              exact rawFrame01Block1160_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1161=true
              exact rawFrame01Block1161_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1162=true
              exact rawFrame01Block1162_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1163=true
              exact rawFrame01Block1163_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1164=true
              exact rawFrame01Block1164_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1165=true
              exact rawFrame01Block1165_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1166=true
              exact rawFrame01Block1166_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1167=true
              exact rawFrame01Block1167_checked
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
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1168=true
              exact rawFrame01Block1168_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1169=true
              exact rawFrame01Block1169_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1170=true
              exact rawFrame01Block1170_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1171=true
              exact rawFrame01Block1171_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1172=true
              exact rawFrame01Block1172_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1173=true
              exact rawFrame01Block1173_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1174=true
              exact rawFrame01Block1174_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1175=true
              exact rawFrame01Block1175_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1176=true
              exact rawFrame01Block1176_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1177=true
              exact rawFrame01Block1177_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1178=true
              exact rawFrame01Block1178_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1179=true
              exact rawFrame01Block1179_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1180=true
              exact rawFrame01Block1180_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1181=true
              exact rawFrame01Block1181_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1182=true
              exact rawFrame01Block1182_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1183=true
              exact rawFrame01Block1183_checked
  ·
    change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01036Lookup b)=true
    rw [show rawPart01036Lookup b=#[] by simp only [rawPart01036Lookup,if_neg hc]]
    rfl

theorem RawPart01036_size (b : Nat) (hb : b<32) : (rawPart01036Lookup b).size=min 256 (657800-256*(1152+b)) := by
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
              change rawFrame01Block1152.size=min 256 (657800-256*(1152+0))
              have he : min 256 (657800-256*(1152+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1152_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame01Block1153.size=min 256 (657800-256*(1152+1))
              have he : min 256 (657800-256*(1152+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1153_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame01Block1154.size=min 256 (657800-256*(1152+2))
              have he : min 256 (657800-256*(1152+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1154_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame01Block1155.size=min 256 (657800-256*(1152+3))
              have he : min 256 (657800-256*(1152+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1155_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame01Block1156.size=min 256 (657800-256*(1152+4))
              have he : min 256 (657800-256*(1152+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1156_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame01Block1157.size=min 256 (657800-256*(1152+5))
              have he : min 256 (657800-256*(1152+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1157_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame01Block1158.size=min 256 (657800-256*(1152+6))
              have he : min 256 (657800-256*(1152+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1158_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame01Block1159.size=min 256 (657800-256*(1152+7))
              have he : min 256 (657800-256*(1152+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1159_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame01Block1160.size=min 256 (657800-256*(1152+8))
              have he : min 256 (657800-256*(1152+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1160_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame01Block1161.size=min 256 (657800-256*(1152+9))
              have he : min 256 (657800-256*(1152+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1161_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame01Block1162.size=min 256 (657800-256*(1152+10))
              have he : min 256 (657800-256*(1152+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1162_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame01Block1163.size=min 256 (657800-256*(1152+11))
              have he : min 256 (657800-256*(1152+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1163_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame01Block1164.size=min 256 (657800-256*(1152+12))
              have he : min 256 (657800-256*(1152+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1164_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame01Block1165.size=min 256 (657800-256*(1152+13))
              have he : min 256 (657800-256*(1152+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1165_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame01Block1166.size=min 256 (657800-256*(1152+14))
              have he : min 256 (657800-256*(1152+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1166_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame01Block1167.size=min 256 (657800-256*(1152+15))
              have he : min 256 (657800-256*(1152+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1167_size_checked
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
              change rawFrame01Block1168.size=min 256 (657800-256*(1152+16))
              have he : min 256 (657800-256*(1152+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1168_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame01Block1169.size=min 256 (657800-256*(1152+17))
              have he : min 256 (657800-256*(1152+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1169_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame01Block1170.size=min 256 (657800-256*(1152+18))
              have he : min 256 (657800-256*(1152+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1170_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame01Block1171.size=min 256 (657800-256*(1152+19))
              have he : min 256 (657800-256*(1152+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1171_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame01Block1172.size=min 256 (657800-256*(1152+20))
              have he : min 256 (657800-256*(1152+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1172_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame01Block1173.size=min 256 (657800-256*(1152+21))
              have he : min 256 (657800-256*(1152+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1173_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame01Block1174.size=min 256 (657800-256*(1152+22))
              have he : min 256 (657800-256*(1152+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1174_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame01Block1175.size=min 256 (657800-256*(1152+23))
              have he : min 256 (657800-256*(1152+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1175_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame01Block1176.size=min 256 (657800-256*(1152+24))
              have he : min 256 (657800-256*(1152+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1176_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame01Block1177.size=min 256 (657800-256*(1152+25))
              have he : min 256 (657800-256*(1152+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1177_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame01Block1178.size=min 256 (657800-256*(1152+26))
              have he : min 256 (657800-256*(1152+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1178_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame01Block1179.size=min 256 (657800-256*(1152+27))
              have he : min 256 (657800-256*(1152+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1179_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame01Block1180.size=min 256 (657800-256*(1152+28))
              have he : min 256 (657800-256*(1152+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1180_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame01Block1181.size=min 256 (657800-256*(1152+29))
              have he : min 256 (657800-256*(1152+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1181_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame01Block1182.size=min 256 (657800-256*(1152+30))
              have he : min 256 (657800-256*(1152+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1182_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame01Block1183.size=min 256 (657800-256*(1152+31))
              have he : min 256 (657800-256*(1152+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1183_size_checked
  ·
    have he : 657800≤256*(1152+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart01036Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart01036_boundary (b : Nat) (hb : b<32) (hpos : 0<1152+b) (hactive : 256*(1152+b)<657800) :
    ((if b=0 then rawPart01036Previous else rawPart01036Lookup (b-1))[255]!).singletonWord <
      ((rawPart01036Lookup b)[0]!).singletonWord := by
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
            change (rawFrame01Block1151[255]!).singletonWord<(rawFrame01Block1152[0]!).singletonWord
            have hs : rawFrame01Block1151.size=256 := beq_iff_eq.mp rawFrame01Block1151_size_checked
            have hh := of_decide_eq_true rawFrame01Block1152_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame01Block1152[255]!).singletonWord<(rawFrame01Block1153[0]!).singletonWord
            have hs : rawFrame01Block1152.size=256 := beq_iff_eq.mp rawFrame01Block1152_size_checked
            have hh := of_decide_eq_true rawFrame01Block1153_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame01Block1153[255]!).singletonWord<(rawFrame01Block1154[0]!).singletonWord
            have hs : rawFrame01Block1153.size=256 := beq_iff_eq.mp rawFrame01Block1153_size_checked
            have hh := of_decide_eq_true rawFrame01Block1154_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame01Block1154[255]!).singletonWord<(rawFrame01Block1155[0]!).singletonWord
            have hs : rawFrame01Block1154.size=256 := beq_iff_eq.mp rawFrame01Block1154_size_checked
            have hh := of_decide_eq_true rawFrame01Block1155_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame01Block1155[255]!).singletonWord<(rawFrame01Block1156[0]!).singletonWord
            have hs : rawFrame01Block1155.size=256 := beq_iff_eq.mp rawFrame01Block1155_size_checked
            have hh := of_decide_eq_true rawFrame01Block1156_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame01Block1156[255]!).singletonWord<(rawFrame01Block1157[0]!).singletonWord
            have hs : rawFrame01Block1156.size=256 := beq_iff_eq.mp rawFrame01Block1156_size_checked
            have hh := of_decide_eq_true rawFrame01Block1157_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame01Block1157[255]!).singletonWord<(rawFrame01Block1158[0]!).singletonWord
            have hs : rawFrame01Block1157.size=256 := beq_iff_eq.mp rawFrame01Block1157_size_checked
            have hh := of_decide_eq_true rawFrame01Block1158_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame01Block1158[255]!).singletonWord<(rawFrame01Block1159[0]!).singletonWord
            have hs : rawFrame01Block1158.size=256 := beq_iff_eq.mp rawFrame01Block1158_size_checked
            have hh := of_decide_eq_true rawFrame01Block1159_boundary_checked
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
            change (rawFrame01Block1159[255]!).singletonWord<(rawFrame01Block1160[0]!).singletonWord
            have hs : rawFrame01Block1159.size=256 := beq_iff_eq.mp rawFrame01Block1159_size_checked
            have hh := of_decide_eq_true rawFrame01Block1160_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame01Block1160[255]!).singletonWord<(rawFrame01Block1161[0]!).singletonWord
            have hs : rawFrame01Block1160.size=256 := beq_iff_eq.mp rawFrame01Block1160_size_checked
            have hh := of_decide_eq_true rawFrame01Block1161_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame01Block1161[255]!).singletonWord<(rawFrame01Block1162[0]!).singletonWord
            have hs : rawFrame01Block1161.size=256 := beq_iff_eq.mp rawFrame01Block1161_size_checked
            have hh := of_decide_eq_true rawFrame01Block1162_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame01Block1162[255]!).singletonWord<(rawFrame01Block1163[0]!).singletonWord
            have hs : rawFrame01Block1162.size=256 := beq_iff_eq.mp rawFrame01Block1162_size_checked
            have hh := of_decide_eq_true rawFrame01Block1163_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame01Block1163[255]!).singletonWord<(rawFrame01Block1164[0]!).singletonWord
            have hs : rawFrame01Block1163.size=256 := beq_iff_eq.mp rawFrame01Block1163_size_checked
            have hh := of_decide_eq_true rawFrame01Block1164_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame01Block1164[255]!).singletonWord<(rawFrame01Block1165[0]!).singletonWord
            have hs : rawFrame01Block1164.size=256 := beq_iff_eq.mp rawFrame01Block1164_size_checked
            have hh := of_decide_eq_true rawFrame01Block1165_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame01Block1165[255]!).singletonWord<(rawFrame01Block1166[0]!).singletonWord
            have hs : rawFrame01Block1165.size=256 := beq_iff_eq.mp rawFrame01Block1165_size_checked
            have hh := of_decide_eq_true rawFrame01Block1166_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame01Block1166[255]!).singletonWord<(rawFrame01Block1167[0]!).singletonWord
            have hs : rawFrame01Block1166.size=256 := beq_iff_eq.mp rawFrame01Block1166_size_checked
            have hh := of_decide_eq_true rawFrame01Block1167_boundary_checked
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
            change (rawFrame01Block1167[255]!).singletonWord<(rawFrame01Block1168[0]!).singletonWord
            have hs : rawFrame01Block1167.size=256 := beq_iff_eq.mp rawFrame01Block1167_size_checked
            have hh := of_decide_eq_true rawFrame01Block1168_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame01Block1168[255]!).singletonWord<(rawFrame01Block1169[0]!).singletonWord
            have hs : rawFrame01Block1168.size=256 := beq_iff_eq.mp rawFrame01Block1168_size_checked
            have hh := of_decide_eq_true rawFrame01Block1169_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame01Block1169[255]!).singletonWord<(rawFrame01Block1170[0]!).singletonWord
            have hs : rawFrame01Block1169.size=256 := beq_iff_eq.mp rawFrame01Block1169_size_checked
            have hh := of_decide_eq_true rawFrame01Block1170_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame01Block1170[255]!).singletonWord<(rawFrame01Block1171[0]!).singletonWord
            have hs : rawFrame01Block1170.size=256 := beq_iff_eq.mp rawFrame01Block1170_size_checked
            have hh := of_decide_eq_true rawFrame01Block1171_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame01Block1171[255]!).singletonWord<(rawFrame01Block1172[0]!).singletonWord
            have hs : rawFrame01Block1171.size=256 := beq_iff_eq.mp rawFrame01Block1171_size_checked
            have hh := of_decide_eq_true rawFrame01Block1172_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame01Block1172[255]!).singletonWord<(rawFrame01Block1173[0]!).singletonWord
            have hs : rawFrame01Block1172.size=256 := beq_iff_eq.mp rawFrame01Block1172_size_checked
            have hh := of_decide_eq_true rawFrame01Block1173_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame01Block1173[255]!).singletonWord<(rawFrame01Block1174[0]!).singletonWord
            have hs : rawFrame01Block1173.size=256 := beq_iff_eq.mp rawFrame01Block1173_size_checked
            have hh := of_decide_eq_true rawFrame01Block1174_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame01Block1174[255]!).singletonWord<(rawFrame01Block1175[0]!).singletonWord
            have hs : rawFrame01Block1174.size=256 := beq_iff_eq.mp rawFrame01Block1174_size_checked
            have hh := of_decide_eq_true rawFrame01Block1175_boundary_checked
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
            change (rawFrame01Block1175[255]!).singletonWord<(rawFrame01Block1176[0]!).singletonWord
            have hs : rawFrame01Block1175.size=256 := beq_iff_eq.mp rawFrame01Block1175_size_checked
            have hh := of_decide_eq_true rawFrame01Block1176_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame01Block1176[255]!).singletonWord<(rawFrame01Block1177[0]!).singletonWord
            have hs : rawFrame01Block1176.size=256 := beq_iff_eq.mp rawFrame01Block1176_size_checked
            have hh := of_decide_eq_true rawFrame01Block1177_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame01Block1177[255]!).singletonWord<(rawFrame01Block1178[0]!).singletonWord
            have hs : rawFrame01Block1177.size=256 := beq_iff_eq.mp rawFrame01Block1177_size_checked
            have hh := of_decide_eq_true rawFrame01Block1178_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame01Block1178[255]!).singletonWord<(rawFrame01Block1179[0]!).singletonWord
            have hs : rawFrame01Block1178.size=256 := beq_iff_eq.mp rawFrame01Block1178_size_checked
            have hh := of_decide_eq_true rawFrame01Block1179_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame01Block1179[255]!).singletonWord<(rawFrame01Block1180[0]!).singletonWord
            have hs : rawFrame01Block1179.size=256 := beq_iff_eq.mp rawFrame01Block1179_size_checked
            have hh := of_decide_eq_true rawFrame01Block1180_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame01Block1180[255]!).singletonWord<(rawFrame01Block1181[0]!).singletonWord
            have hs : rawFrame01Block1180.size=256 := beq_iff_eq.mp rawFrame01Block1180_size_checked
            have hh := of_decide_eq_true rawFrame01Block1181_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame01Block1181[255]!).singletonWord<(rawFrame01Block1182[0]!).singletonWord
            have hs : rawFrame01Block1181.size=256 := beq_iff_eq.mp rawFrame01Block1181_size_checked
            have hh := of_decide_eq_true rawFrame01Block1182_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame01Block1182[255]!).singletonWord<(rawFrame01Block1183[0]!).singletonWord
            have hs : rawFrame01Block1182.size=256 := beq_iff_eq.mp rawFrame01Block1182_size_checked
            have hh := of_decide_eq_true rawFrame01Block1183_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart01036_checked
#print axioms RawPart01036_size
#print axioms RawPart01036_boundary

end TanukiP62.RawSyndromeCover.CertificateData
