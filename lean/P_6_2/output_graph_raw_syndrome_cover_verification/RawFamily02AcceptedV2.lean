import P_6_2.output_graph_raw_syndrome_cover_verification.RawLengthTransfer
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily02Parts
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02000Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02001Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02002Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02003Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02004Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02005Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02006Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02007Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02008Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02009Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02010Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02011Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02012Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02013Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02014Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02015Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02016Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02017Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02018Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02019Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02020Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02021Accepted

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFamily02_parts_checked (p b : Nat) : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawFamily02Parts p b)=true := by
  by_cases hp : p<22
  ·
    by_cases h11 : p<11
    ·
      by_cases h5 : p<5
      ·
        by_cases h2 : p<2
        ·
          by_cases h1 : p<1
          ·
            have he : p=0 := by omega
            subst p
            change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02000Lookup b)=true
            exact RawPart02000_checked b
          ·
            have he : p=1 := by omega
            subst p
            change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02001Lookup b)=true
            exact RawPart02001_checked b
        ·
          by_cases h3 : p<3
          ·
            have he : p=2 := by omega
            subst p
            change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02002Lookup b)=true
            exact RawPart02002_checked b
          ·
            by_cases h4 : p<4
            ·
              have he : p=3 := by omega
              subst p
              change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02003Lookup b)=true
              exact RawPart02003_checked b
            ·
              have he : p=4 := by omega
              subst p
              change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02004Lookup b)=true
              exact RawPart02004_checked b
      ·
        by_cases h8 : p<8
        ·
          by_cases h6 : p<6
          ·
            have he : p=5 := by omega
            subst p
            change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02005Lookup b)=true
            exact RawPart02005_checked b
          ·
            by_cases h7 : p<7
            ·
              have he : p=6 := by omega
              subst p
              change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02006Lookup b)=true
              exact RawPart02006_checked b
            ·
              have he : p=7 := by omega
              subst p
              change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02007Lookup b)=true
              exact RawPart02007_checked b
        ·
          by_cases h9 : p<9
          ·
            have he : p=8 := by omega
            subst p
            change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02008Lookup b)=true
            exact RawPart02008_checked b
          ·
            by_cases h10 : p<10
            ·
              have he : p=9 := by omega
              subst p
              change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02009Lookup b)=true
              exact RawPart02009_checked b
            ·
              have he : p=10 := by omega
              subst p
              change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02010Lookup b)=true
              exact RawPart02010_checked b
    ·
      by_cases h16 : p<16
      ·
        by_cases h13 : p<13
        ·
          by_cases h12 : p<12
          ·
            have he : p=11 := by omega
            subst p
            change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02011Lookup b)=true
            exact RawPart02011_checked b
          ·
            have he : p=12 := by omega
            subst p
            change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02012Lookup b)=true
            exact RawPart02012_checked b
        ·
          by_cases h14 : p<14
          ·
            have he : p=13 := by omega
            subst p
            change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02013Lookup b)=true
            exact RawPart02013_checked b
          ·
            by_cases h15 : p<15
            ·
              have he : p=14 := by omega
              subst p
              change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02014Lookup b)=true
              exact RawPart02014_checked b
            ·
              have he : p=15 := by omega
              subst p
              change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02015Lookup b)=true
              exact RawPart02015_checked b
      ·
        by_cases h19 : p<19
        ·
          by_cases h17 : p<17
          ·
            have he : p=16 := by omega
            subst p
            change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02016Lookup b)=true
            exact RawPart02016_checked b
          ·
            by_cases h18 : p<18
            ·
              have he : p=17 := by omega
              subst p
              change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02017Lookup b)=true
              exact RawPart02017_checked b
            ·
              have he : p=18 := by omega
              subst p
              change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02018Lookup b)=true
              exact RawPart02018_checked b
        ·
          by_cases h20 : p<20
          ·
            have he : p=19 := by omega
            subst p
            change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02019Lookup b)=true
            exact RawPart02019_checked b
          ·
            by_cases h21 : p<21
            ·
              have he : p=20 := by omega
              subst p
              change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02020Lookup b)=true
              exact RawPart02020_checked b
            ·
              have he : p=21 := by omega
              subst p
              change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02021Lookup b)=true
              exact RawPart02021_checked b
  ·
    rw [show rawFamily02Parts p b=#[] by simp only [rawFamily02Parts,if_neg hp]]
    rfl

theorem rawFamily02_parts_size (p b : Nat) (hb : b<32) : (rawFamily02Parts p b).size=min 256 (177100-256*(32*p+b)) := by
  by_cases hp : p<22
  ·
    by_cases h11 : p<11
    ·
      by_cases h5 : p<5
      ·
        by_cases h2 : p<2
        ·
          by_cases h1 : p<1
          ·
            have he : p=0 := by omega
            subst p
            change (rawPart02000Lookup b).size=min 256 (177100-256*(32*0+b))
            exact RawPart02000_size b hb
          ·
            have he : p=1 := by omega
            subst p
            change (rawPart02001Lookup b).size=min 256 (177100-256*(32*1+b))
            exact RawPart02001_size b hb
        ·
          by_cases h3 : p<3
          ·
            have he : p=2 := by omega
            subst p
            change (rawPart02002Lookup b).size=min 256 (177100-256*(32*2+b))
            exact RawPart02002_size b hb
          ·
            by_cases h4 : p<4
            ·
              have he : p=3 := by omega
              subst p
              change (rawPart02003Lookup b).size=min 256 (177100-256*(32*3+b))
              exact RawPart02003_size b hb
            ·
              have he : p=4 := by omega
              subst p
              change (rawPart02004Lookup b).size=min 256 (177100-256*(32*4+b))
              exact RawPart02004_size b hb
      ·
        by_cases h8 : p<8
        ·
          by_cases h6 : p<6
          ·
            have he : p=5 := by omega
            subst p
            change (rawPart02005Lookup b).size=min 256 (177100-256*(32*5+b))
            exact RawPart02005_size b hb
          ·
            by_cases h7 : p<7
            ·
              have he : p=6 := by omega
              subst p
              change (rawPart02006Lookup b).size=min 256 (177100-256*(32*6+b))
              exact RawPart02006_size b hb
            ·
              have he : p=7 := by omega
              subst p
              change (rawPart02007Lookup b).size=min 256 (177100-256*(32*7+b))
              exact RawPart02007_size b hb
        ·
          by_cases h9 : p<9
          ·
            have he : p=8 := by omega
            subst p
            change (rawPart02008Lookup b).size=min 256 (177100-256*(32*8+b))
            exact RawPart02008_size b hb
          ·
            by_cases h10 : p<10
            ·
              have he : p=9 := by omega
              subst p
              change (rawPart02009Lookup b).size=min 256 (177100-256*(32*9+b))
              exact RawPart02009_size b hb
            ·
              have he : p=10 := by omega
              subst p
              change (rawPart02010Lookup b).size=min 256 (177100-256*(32*10+b))
              exact RawPart02010_size b hb
    ·
      by_cases h16 : p<16
      ·
        by_cases h13 : p<13
        ·
          by_cases h12 : p<12
          ·
            have he : p=11 := by omega
            subst p
            change (rawPart02011Lookup b).size=min 256 (177100-256*(32*11+b))
            exact RawPart02011_size b hb
          ·
            have he : p=12 := by omega
            subst p
            change (rawPart02012Lookup b).size=min 256 (177100-256*(32*12+b))
            exact RawPart02012_size b hb
        ·
          by_cases h14 : p<14
          ·
            have he : p=13 := by omega
            subst p
            change (rawPart02013Lookup b).size=min 256 (177100-256*(32*13+b))
            exact RawPart02013_size b hb
          ·
            by_cases h15 : p<15
            ·
              have he : p=14 := by omega
              subst p
              change (rawPart02014Lookup b).size=min 256 (177100-256*(32*14+b))
              exact RawPart02014_size b hb
            ·
              have he : p=15 := by omega
              subst p
              change (rawPart02015Lookup b).size=min 256 (177100-256*(32*15+b))
              exact RawPart02015_size b hb
      ·
        by_cases h19 : p<19
        ·
          by_cases h17 : p<17
          ·
            have he : p=16 := by omega
            subst p
            change (rawPart02016Lookup b).size=min 256 (177100-256*(32*16+b))
            exact RawPart02016_size b hb
          ·
            by_cases h18 : p<18
            ·
              have he : p=17 := by omega
              subst p
              change (rawPart02017Lookup b).size=min 256 (177100-256*(32*17+b))
              exact RawPart02017_size b hb
            ·
              have he : p=18 := by omega
              subst p
              change (rawPart02018Lookup b).size=min 256 (177100-256*(32*18+b))
              exact RawPart02018_size b hb
        ·
          by_cases h20 : p<20
          ·
            have he : p=19 := by omega
            subst p
            change (rawPart02019Lookup b).size=min 256 (177100-256*(32*19+b))
            exact RawPart02019_size b hb
          ·
            by_cases h21 : p<21
            ·
              have he : p=20 := by omega
              subst p
              change (rawPart02020Lookup b).size=min 256 (177100-256*(32*20+b))
              exact RawPart02020_size b hb
            ·
              have he : p=21 := by omega
              subst p
              change (rawPart02021Lookup b).size=min 256 (177100-256*(32*21+b))
              exact RawPart02021_size b hb
  ·
    have he : 177100≤256*(32*p+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawFamily02Parts,if_neg hp,Array.size_empty,Nat.min_zero]

theorem rawFamily02_parts_boundary (p b : Nat) (hb : b<32) (hpos : 0<32*p+b) (hactive : 256*(32*p+b)<177100) :
    ((if b=0 then rawFamily02Previous p else rawFamily02Parts p (b-1))[255]!).singletonWord <
      ((rawFamily02Parts p b)[0]!).singletonWord := by
  have hp : p<22 := by omega
  by_cases h11 : p<11
  ·
    by_cases h5 : p<5
    ·
      by_cases h2 : p<2
      ·
        by_cases h1 : p<1
        ·
          have he : p=0 := by omega
          subst p
          change ((if b=0 then rawPart02000Previous else rawPart02000Lookup (b-1))[255]!).singletonWord<((rawPart02000Lookup b)[0]!).singletonWord
          exact RawPart02000_boundary b hb hpos hactive
        ·
          have he : p=1 := by omega
          subst p
          change ((if b=0 then rawPart02001Previous else rawPart02001Lookup (b-1))[255]!).singletonWord<((rawPart02001Lookup b)[0]!).singletonWord
          exact RawPart02001_boundary b hb hpos hactive
      ·
        by_cases h3 : p<3
        ·
          have he : p=2 := by omega
          subst p
          change ((if b=0 then rawPart02002Previous else rawPart02002Lookup (b-1))[255]!).singletonWord<((rawPart02002Lookup b)[0]!).singletonWord
          exact RawPart02002_boundary b hb hpos hactive
        ·
          by_cases h4 : p<4
          ·
            have he : p=3 := by omega
            subst p
            change ((if b=0 then rawPart02003Previous else rawPart02003Lookup (b-1))[255]!).singletonWord<((rawPart02003Lookup b)[0]!).singletonWord
            exact RawPart02003_boundary b hb hpos hactive
          ·
            have he : p=4 := by omega
            subst p
            change ((if b=0 then rawPart02004Previous else rawPart02004Lookup (b-1))[255]!).singletonWord<((rawPart02004Lookup b)[0]!).singletonWord
            exact RawPart02004_boundary b hb hpos hactive
    ·
      by_cases h8 : p<8
      ·
        by_cases h6 : p<6
        ·
          have he : p=5 := by omega
          subst p
          change ((if b=0 then rawPart02005Previous else rawPart02005Lookup (b-1))[255]!).singletonWord<((rawPart02005Lookup b)[0]!).singletonWord
          exact RawPart02005_boundary b hb hpos hactive
        ·
          by_cases h7 : p<7
          ·
            have he : p=6 := by omega
            subst p
            change ((if b=0 then rawPart02006Previous else rawPart02006Lookup (b-1))[255]!).singletonWord<((rawPart02006Lookup b)[0]!).singletonWord
            exact RawPart02006_boundary b hb hpos hactive
          ·
            have he : p=7 := by omega
            subst p
            change ((if b=0 then rawPart02007Previous else rawPart02007Lookup (b-1))[255]!).singletonWord<((rawPart02007Lookup b)[0]!).singletonWord
            exact RawPart02007_boundary b hb hpos hactive
      ·
        by_cases h9 : p<9
        ·
          have he : p=8 := by omega
          subst p
          change ((if b=0 then rawPart02008Previous else rawPart02008Lookup (b-1))[255]!).singletonWord<((rawPart02008Lookup b)[0]!).singletonWord
          exact RawPart02008_boundary b hb hpos hactive
        ·
          by_cases h10 : p<10
          ·
            have he : p=9 := by omega
            subst p
            change ((if b=0 then rawPart02009Previous else rawPart02009Lookup (b-1))[255]!).singletonWord<((rawPart02009Lookup b)[0]!).singletonWord
            exact RawPart02009_boundary b hb hpos hactive
          ·
            have he : p=10 := by omega
            subst p
            change ((if b=0 then rawPart02010Previous else rawPart02010Lookup (b-1))[255]!).singletonWord<((rawPart02010Lookup b)[0]!).singletonWord
            exact RawPart02010_boundary b hb hpos hactive
  ·
    by_cases h16 : p<16
    ·
      by_cases h13 : p<13
      ·
        by_cases h12 : p<12
        ·
          have he : p=11 := by omega
          subst p
          change ((if b=0 then rawPart02011Previous else rawPart02011Lookup (b-1))[255]!).singletonWord<((rawPart02011Lookup b)[0]!).singletonWord
          exact RawPart02011_boundary b hb hpos hactive
        ·
          have he : p=12 := by omega
          subst p
          change ((if b=0 then rawPart02012Previous else rawPart02012Lookup (b-1))[255]!).singletonWord<((rawPart02012Lookup b)[0]!).singletonWord
          exact RawPart02012_boundary b hb hpos hactive
      ·
        by_cases h14 : p<14
        ·
          have he : p=13 := by omega
          subst p
          change ((if b=0 then rawPart02013Previous else rawPart02013Lookup (b-1))[255]!).singletonWord<((rawPart02013Lookup b)[0]!).singletonWord
          exact RawPart02013_boundary b hb hpos hactive
        ·
          by_cases h15 : p<15
          ·
            have he : p=14 := by omega
            subst p
            change ((if b=0 then rawPart02014Previous else rawPart02014Lookup (b-1))[255]!).singletonWord<((rawPart02014Lookup b)[0]!).singletonWord
            exact RawPart02014_boundary b hb hpos hactive
          ·
            have he : p=15 := by omega
            subst p
            change ((if b=0 then rawPart02015Previous else rawPart02015Lookup (b-1))[255]!).singletonWord<((rawPart02015Lookup b)[0]!).singletonWord
            exact RawPart02015_boundary b hb hpos hactive
    ·
      by_cases h19 : p<19
      ·
        by_cases h17 : p<17
        ·
          have he : p=16 := by omega
          subst p
          change ((if b=0 then rawPart02016Previous else rawPart02016Lookup (b-1))[255]!).singletonWord<((rawPart02016Lookup b)[0]!).singletonWord
          exact RawPart02016_boundary b hb hpos hactive
        ·
          by_cases h18 : p<18
          ·
            have he : p=17 := by omega
            subst p
            change ((if b=0 then rawPart02017Previous else rawPart02017Lookup (b-1))[255]!).singletonWord<((rawPart02017Lookup b)[0]!).singletonWord
            exact RawPart02017_boundary b hb hpos hactive
          ·
            have he : p=18 := by omega
            subst p
            change ((if b=0 then rawPart02018Previous else rawPart02018Lookup (b-1))[255]!).singletonWord<((rawPart02018Lookup b)[0]!).singletonWord
            exact RawPart02018_boundary b hb hpos hactive
      ·
        by_cases h20 : p<20
        ·
          have he : p=19 := by omega
          subst p
          change ((if b=0 then rawPart02019Previous else rawPart02019Lookup (b-1))[255]!).singletonWord<((rawPart02019Lookup b)[0]!).singletonWord
          exact RawPart02019_boundary b hb hpos hactive
        ·
          by_cases h21 : p<21
          ·
            have he : p=20 := by omega
            subst p
            change ((if b=0 then rawPart02020Previous else rawPart02020Lookup (b-1))[255]!).singletonWord<((rawPart02020Lookup b)[0]!).singletonWord
            exact RawPart02020_boundary b hb hpos hactive
          ·
            have he : p=21 := by omega
            subst p
            change ((if b=0 then rawPart02021Previous else rawPart02021Lookup (b-1))[255]!).singletonWord<((rawPart02021Lookup b)[0]!).singletonWord
            exact RawPart02021_boundary b hb hpos hactive

theorem rawFamily02_previous_eq (p : Nat) (hp0 : 0<p) (hactive : 256*(32*p)<177100) : rawFamily02Parts (p-1) 31=rawFamily02Previous p := by
  have hp : p<22 := by omega
  by_cases h11 : p<11
  ·
    by_cases h5 : p<5
    ·
      by_cases h2 : p<2
      ·
        by_cases h1 : p<1
        ·
          have he : p=0 := by omega
          subst p
          omega
        ·
          have he : p=1 := by omega
          subst p
          change rawPart02000Lookup 31=rawPart02001Previous
          rfl
      ·
        by_cases h3 : p<3
        ·
          have he : p=2 := by omega
          subst p
          change rawPart02001Lookup 31=rawPart02002Previous
          rfl
        ·
          by_cases h4 : p<4
          ·
            have he : p=3 := by omega
            subst p
            change rawPart02002Lookup 31=rawPart02003Previous
            rfl
          ·
            have he : p=4 := by omega
            subst p
            change rawPart02003Lookup 31=rawPart02004Previous
            rfl
    ·
      by_cases h8 : p<8
      ·
        by_cases h6 : p<6
        ·
          have he : p=5 := by omega
          subst p
          change rawPart02004Lookup 31=rawPart02005Previous
          rfl
        ·
          by_cases h7 : p<7
          ·
            have he : p=6 := by omega
            subst p
            change rawPart02005Lookup 31=rawPart02006Previous
            rfl
          ·
            have he : p=7 := by omega
            subst p
            change rawPart02006Lookup 31=rawPart02007Previous
            rfl
      ·
        by_cases h9 : p<9
        ·
          have he : p=8 := by omega
          subst p
          change rawPart02007Lookup 31=rawPart02008Previous
          rfl
        ·
          by_cases h10 : p<10
          ·
            have he : p=9 := by omega
            subst p
            change rawPart02008Lookup 31=rawPart02009Previous
            rfl
          ·
            have he : p=10 := by omega
            subst p
            change rawPart02009Lookup 31=rawPart02010Previous
            rfl
  ·
    by_cases h16 : p<16
    ·
      by_cases h13 : p<13
      ·
        by_cases h12 : p<12
        ·
          have he : p=11 := by omega
          subst p
          change rawPart02010Lookup 31=rawPart02011Previous
          rfl
        ·
          have he : p=12 := by omega
          subst p
          change rawPart02011Lookup 31=rawPart02012Previous
          rfl
      ·
        by_cases h14 : p<14
        ·
          have he : p=13 := by omega
          subst p
          change rawPart02012Lookup 31=rawPart02013Previous
          rfl
        ·
          by_cases h15 : p<15
          ·
            have he : p=14 := by omega
            subst p
            change rawPart02013Lookup 31=rawPart02014Previous
            rfl
          ·
            have he : p=15 := by omega
            subst p
            change rawPart02014Lookup 31=rawPart02015Previous
            rfl
    ·
      by_cases h19 : p<19
      ·
        by_cases h17 : p<17
        ·
          have he : p=16 := by omega
          subst p
          change rawPart02015Lookup 31=rawPart02016Previous
          rfl
        ·
          by_cases h18 : p<18
          ·
            have he : p=17 := by omega
            subst p
            change rawPart02016Lookup 31=rawPart02017Previous
            rfl
          ·
            have he : p=18 := by omega
            subst p
            change rawPart02017Lookup 31=rawPart02018Previous
            rfl
      ·
        by_cases h20 : p<20
        ·
          have he : p=19 := by omega
          subst p
          change rawPart02018Lookup 31=rawPart02019Previous
          rfl
        ·
          by_cases h21 : p<21
          ·
            have he : p=20 := by omega
            subst p
            change rawPart02019Lookup 31=rawPart02020Previous
            rfl
          ·
            have he : p=21 := by omega
            subst p
            change rawPart02020Lookup 31=rawPart02021Previous
            rfl

def rawFamily02_checkedParts : CheckedParts (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) 177100 rawFamily02Parts rawFamily02Previous where
  checked := rawFamily02_parts_checked
  size := rawFamily02_parts_size
  boundary := rawFamily02_parts_boundary
  previous_eq := rawFamily02_previous_eq

theorem rawFamily02_stream : CheckedStream 177100 (joinedBlocks rawFamily02Parts) (recordCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2)) (fun r => r.singletonWord) :=
  checked_stream_of_parts _ _ _ _ _ _ rawFamily02_checkedParts

theorem rawFamily02_accepted : AcceptedFrame (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) 177100 (fun i => FiniteCertificateBlocks.get (joinedBlocks rawFamily02Parts) i.val) := by
  have hN : (getRawFrame 2).expectedLength=177100 := by decide +kernel
  have hs : CheckedStream (getRawFrame 2).expectedLength (joinedBlocks rawFamily02Parts) (recordCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2)) (fun r => r.singletonWord) := by
    rw [hN]
    exact rawFamily02_stream
  have h := accepted_frame_of_stream 2 (by decide) targetLengths[2]! (getNormalizedTarget 2) (joinedBlocks rawFamily02Parts) hs
  exact accepted_frame_length_transfer (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2)
    (FiniteCertificateBlocks.get (joinedBlocks rawFamily02Parts)) hN h

#print axioms rawFamily02_stream
#print axioms rawFamily02_accepted

end TanukiP62.RawSyndromeCover.CertificateData
