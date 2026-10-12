import P_6_2.output_graph_raw_syndrome_cover_verification.RawLengthTransfer
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily09Parts
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09000Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09001Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09002Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09003Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09004Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09005Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09006Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09007Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09008Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09009Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09010Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09011Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09012Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09013Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09014Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09015Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09016Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09017Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09018Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09019Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09020Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09021Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09022Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09023Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09024Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09025Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09026Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09027Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09028Accepted

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFamily09_parts_checked (p b : Nat) : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawFamily09Parts p b)=true := by
  by_cases hp : p<29
  ·
    by_cases h14 : p<14
    ·
      by_cases h7 : p<7
      ·
        by_cases h3 : p<3
        ·
          by_cases h1 : p<1
          ·
            have he : p=0 := by omega
            subst p
            change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09000Lookup b)=true
            exact RawPart09000_checked b
          ·
            by_cases h2 : p<2
            ·
              have he : p=1 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09001Lookup b)=true
              exact RawPart09001_checked b
            ·
              have he : p=2 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09002Lookup b)=true
              exact RawPart09002_checked b
        ·
          by_cases h5 : p<5
          ·
            by_cases h4 : p<4
            ·
              have he : p=3 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09003Lookup b)=true
              exact RawPart09003_checked b
            ·
              have he : p=4 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09004Lookup b)=true
              exact RawPart09004_checked b
          ·
            by_cases h6 : p<6
            ·
              have he : p=5 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09005Lookup b)=true
              exact RawPart09005_checked b
            ·
              have he : p=6 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09006Lookup b)=true
              exact RawPart09006_checked b
      ·
        by_cases h10 : p<10
        ·
          by_cases h8 : p<8
          ·
            have he : p=7 := by omega
            subst p
            change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09007Lookup b)=true
            exact RawPart09007_checked b
          ·
            by_cases h9 : p<9
            ·
              have he : p=8 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09008Lookup b)=true
              exact RawPart09008_checked b
            ·
              have he : p=9 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09009Lookup b)=true
              exact RawPart09009_checked b
        ·
          by_cases h12 : p<12
          ·
            by_cases h11 : p<11
            ·
              have he : p=10 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09010Lookup b)=true
              exact RawPart09010_checked b
            ·
              have he : p=11 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09011Lookup b)=true
              exact RawPart09011_checked b
          ·
            by_cases h13 : p<13
            ·
              have he : p=12 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09012Lookup b)=true
              exact RawPart09012_checked b
            ·
              have he : p=13 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09013Lookup b)=true
              exact RawPart09013_checked b
    ·
      by_cases h21 : p<21
      ·
        by_cases h17 : p<17
        ·
          by_cases h15 : p<15
          ·
            have he : p=14 := by omega
            subst p
            change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09014Lookup b)=true
            exact RawPart09014_checked b
          ·
            by_cases h16 : p<16
            ·
              have he : p=15 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09015Lookup b)=true
              exact RawPart09015_checked b
            ·
              have he : p=16 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09016Lookup b)=true
              exact RawPart09016_checked b
        ·
          by_cases h19 : p<19
          ·
            by_cases h18 : p<18
            ·
              have he : p=17 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09017Lookup b)=true
              exact RawPart09017_checked b
            ·
              have he : p=18 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09018Lookup b)=true
              exact RawPart09018_checked b
          ·
            by_cases h20 : p<20
            ·
              have he : p=19 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09019Lookup b)=true
              exact RawPart09019_checked b
            ·
              have he : p=20 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09020Lookup b)=true
              exact RawPart09020_checked b
      ·
        by_cases h25 : p<25
        ·
          by_cases h23 : p<23
          ·
            by_cases h22 : p<22
            ·
              have he : p=21 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09021Lookup b)=true
              exact RawPart09021_checked b
            ·
              have he : p=22 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09022Lookup b)=true
              exact RawPart09022_checked b
          ·
            by_cases h24 : p<24
            ·
              have he : p=23 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09023Lookup b)=true
              exact RawPart09023_checked b
            ·
              have he : p=24 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09024Lookup b)=true
              exact RawPart09024_checked b
        ·
          by_cases h27 : p<27
          ·
            by_cases h26 : p<26
            ·
              have he : p=25 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09025Lookup b)=true
              exact RawPart09025_checked b
            ·
              have he : p=26 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09026Lookup b)=true
              exact RawPart09026_checked b
          ·
            by_cases h28 : p<28
            ·
              have he : p=27 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09027Lookup b)=true
              exact RawPart09027_checked b
            ·
              have he : p=28 := by omega
              subst p
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09028Lookup b)=true
              exact RawPart09028_checked b
  ·
    rw [show rawFamily09Parts p b=#[] by simp only [rawFamily09Parts,if_neg hp]]
    rfl

theorem rawFamily09_parts_size (p b : Nat) (hb : b<32) : (rawFamily09Parts p b).size=min 256 (230230-256*(32*p+b)) := by
  by_cases hp : p<29
  ·
    by_cases h14 : p<14
    ·
      by_cases h7 : p<7
      ·
        by_cases h3 : p<3
        ·
          by_cases h1 : p<1
          ·
            have he : p=0 := by omega
            subst p
            change (rawPart09000Lookup b).size=min 256 (230230-256*(32*0+b))
            exact RawPart09000_size b hb
          ·
            by_cases h2 : p<2
            ·
              have he : p=1 := by omega
              subst p
              change (rawPart09001Lookup b).size=min 256 (230230-256*(32*1+b))
              exact RawPart09001_size b hb
            ·
              have he : p=2 := by omega
              subst p
              change (rawPart09002Lookup b).size=min 256 (230230-256*(32*2+b))
              exact RawPart09002_size b hb
        ·
          by_cases h5 : p<5
          ·
            by_cases h4 : p<4
            ·
              have he : p=3 := by omega
              subst p
              change (rawPart09003Lookup b).size=min 256 (230230-256*(32*3+b))
              exact RawPart09003_size b hb
            ·
              have he : p=4 := by omega
              subst p
              change (rawPart09004Lookup b).size=min 256 (230230-256*(32*4+b))
              exact RawPart09004_size b hb
          ·
            by_cases h6 : p<6
            ·
              have he : p=5 := by omega
              subst p
              change (rawPart09005Lookup b).size=min 256 (230230-256*(32*5+b))
              exact RawPart09005_size b hb
            ·
              have he : p=6 := by omega
              subst p
              change (rawPart09006Lookup b).size=min 256 (230230-256*(32*6+b))
              exact RawPart09006_size b hb
      ·
        by_cases h10 : p<10
        ·
          by_cases h8 : p<8
          ·
            have he : p=7 := by omega
            subst p
            change (rawPart09007Lookup b).size=min 256 (230230-256*(32*7+b))
            exact RawPart09007_size b hb
          ·
            by_cases h9 : p<9
            ·
              have he : p=8 := by omega
              subst p
              change (rawPart09008Lookup b).size=min 256 (230230-256*(32*8+b))
              exact RawPart09008_size b hb
            ·
              have he : p=9 := by omega
              subst p
              change (rawPart09009Lookup b).size=min 256 (230230-256*(32*9+b))
              exact RawPart09009_size b hb
        ·
          by_cases h12 : p<12
          ·
            by_cases h11 : p<11
            ·
              have he : p=10 := by omega
              subst p
              change (rawPart09010Lookup b).size=min 256 (230230-256*(32*10+b))
              exact RawPart09010_size b hb
            ·
              have he : p=11 := by omega
              subst p
              change (rawPart09011Lookup b).size=min 256 (230230-256*(32*11+b))
              exact RawPart09011_size b hb
          ·
            by_cases h13 : p<13
            ·
              have he : p=12 := by omega
              subst p
              change (rawPart09012Lookup b).size=min 256 (230230-256*(32*12+b))
              exact RawPart09012_size b hb
            ·
              have he : p=13 := by omega
              subst p
              change (rawPart09013Lookup b).size=min 256 (230230-256*(32*13+b))
              exact RawPart09013_size b hb
    ·
      by_cases h21 : p<21
      ·
        by_cases h17 : p<17
        ·
          by_cases h15 : p<15
          ·
            have he : p=14 := by omega
            subst p
            change (rawPart09014Lookup b).size=min 256 (230230-256*(32*14+b))
            exact RawPart09014_size b hb
          ·
            by_cases h16 : p<16
            ·
              have he : p=15 := by omega
              subst p
              change (rawPart09015Lookup b).size=min 256 (230230-256*(32*15+b))
              exact RawPart09015_size b hb
            ·
              have he : p=16 := by omega
              subst p
              change (rawPart09016Lookup b).size=min 256 (230230-256*(32*16+b))
              exact RawPart09016_size b hb
        ·
          by_cases h19 : p<19
          ·
            by_cases h18 : p<18
            ·
              have he : p=17 := by omega
              subst p
              change (rawPart09017Lookup b).size=min 256 (230230-256*(32*17+b))
              exact RawPart09017_size b hb
            ·
              have he : p=18 := by omega
              subst p
              change (rawPart09018Lookup b).size=min 256 (230230-256*(32*18+b))
              exact RawPart09018_size b hb
          ·
            by_cases h20 : p<20
            ·
              have he : p=19 := by omega
              subst p
              change (rawPart09019Lookup b).size=min 256 (230230-256*(32*19+b))
              exact RawPart09019_size b hb
            ·
              have he : p=20 := by omega
              subst p
              change (rawPart09020Lookup b).size=min 256 (230230-256*(32*20+b))
              exact RawPart09020_size b hb
      ·
        by_cases h25 : p<25
        ·
          by_cases h23 : p<23
          ·
            by_cases h22 : p<22
            ·
              have he : p=21 := by omega
              subst p
              change (rawPart09021Lookup b).size=min 256 (230230-256*(32*21+b))
              exact RawPart09021_size b hb
            ·
              have he : p=22 := by omega
              subst p
              change (rawPart09022Lookup b).size=min 256 (230230-256*(32*22+b))
              exact RawPart09022_size b hb
          ·
            by_cases h24 : p<24
            ·
              have he : p=23 := by omega
              subst p
              change (rawPart09023Lookup b).size=min 256 (230230-256*(32*23+b))
              exact RawPart09023_size b hb
            ·
              have he : p=24 := by omega
              subst p
              change (rawPart09024Lookup b).size=min 256 (230230-256*(32*24+b))
              exact RawPart09024_size b hb
        ·
          by_cases h27 : p<27
          ·
            by_cases h26 : p<26
            ·
              have he : p=25 := by omega
              subst p
              change (rawPart09025Lookup b).size=min 256 (230230-256*(32*25+b))
              exact RawPart09025_size b hb
            ·
              have he : p=26 := by omega
              subst p
              change (rawPart09026Lookup b).size=min 256 (230230-256*(32*26+b))
              exact RawPart09026_size b hb
          ·
            by_cases h28 : p<28
            ·
              have he : p=27 := by omega
              subst p
              change (rawPart09027Lookup b).size=min 256 (230230-256*(32*27+b))
              exact RawPart09027_size b hb
            ·
              have he : p=28 := by omega
              subst p
              change (rawPart09028Lookup b).size=min 256 (230230-256*(32*28+b))
              exact RawPart09028_size b hb
  ·
    have he : 230230≤256*(32*p+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawFamily09Parts,if_neg hp,Array.size_empty,Nat.min_zero]

theorem rawFamily09_parts_boundary (p b : Nat) (hb : b<32) (hpos : 0<32*p+b) (hactive : 256*(32*p+b)<230230) :
    ((if b=0 then rawFamily09Previous p else rawFamily09Parts p (b-1))[255]!).singletonWord <
      ((rawFamily09Parts p b)[0]!).singletonWord := by
  have hp : p<29 := by omega
  by_cases h14 : p<14
  ·
    by_cases h7 : p<7
    ·
      by_cases h3 : p<3
      ·
        by_cases h1 : p<1
        ·
          have he : p=0 := by omega
          subst p
          change ((if b=0 then rawPart09000Previous else rawPart09000Lookup (b-1))[255]!).singletonWord<((rawPart09000Lookup b)[0]!).singletonWord
          exact RawPart09000_boundary b hb hpos hactive
        ·
          by_cases h2 : p<2
          ·
            have he : p=1 := by omega
            subst p
            change ((if b=0 then rawPart09001Previous else rawPart09001Lookup (b-1))[255]!).singletonWord<((rawPart09001Lookup b)[0]!).singletonWord
            exact RawPart09001_boundary b hb hpos hactive
          ·
            have he : p=2 := by omega
            subst p
            change ((if b=0 then rawPart09002Previous else rawPart09002Lookup (b-1))[255]!).singletonWord<((rawPart09002Lookup b)[0]!).singletonWord
            exact RawPart09002_boundary b hb hpos hactive
      ·
        by_cases h5 : p<5
        ·
          by_cases h4 : p<4
          ·
            have he : p=3 := by omega
            subst p
            change ((if b=0 then rawPart09003Previous else rawPart09003Lookup (b-1))[255]!).singletonWord<((rawPart09003Lookup b)[0]!).singletonWord
            exact RawPart09003_boundary b hb hpos hactive
          ·
            have he : p=4 := by omega
            subst p
            change ((if b=0 then rawPart09004Previous else rawPart09004Lookup (b-1))[255]!).singletonWord<((rawPart09004Lookup b)[0]!).singletonWord
            exact RawPart09004_boundary b hb hpos hactive
        ·
          by_cases h6 : p<6
          ·
            have he : p=5 := by omega
            subst p
            change ((if b=0 then rawPart09005Previous else rawPart09005Lookup (b-1))[255]!).singletonWord<((rawPart09005Lookup b)[0]!).singletonWord
            exact RawPart09005_boundary b hb hpos hactive
          ·
            have he : p=6 := by omega
            subst p
            change ((if b=0 then rawPart09006Previous else rawPart09006Lookup (b-1))[255]!).singletonWord<((rawPart09006Lookup b)[0]!).singletonWord
            exact RawPart09006_boundary b hb hpos hactive
    ·
      by_cases h10 : p<10
      ·
        by_cases h8 : p<8
        ·
          have he : p=7 := by omega
          subst p
          change ((if b=0 then rawPart09007Previous else rawPart09007Lookup (b-1))[255]!).singletonWord<((rawPart09007Lookup b)[0]!).singletonWord
          exact RawPart09007_boundary b hb hpos hactive
        ·
          by_cases h9 : p<9
          ·
            have he : p=8 := by omega
            subst p
            change ((if b=0 then rawPart09008Previous else rawPart09008Lookup (b-1))[255]!).singletonWord<((rawPart09008Lookup b)[0]!).singletonWord
            exact RawPart09008_boundary b hb hpos hactive
          ·
            have he : p=9 := by omega
            subst p
            change ((if b=0 then rawPart09009Previous else rawPart09009Lookup (b-1))[255]!).singletonWord<((rawPart09009Lookup b)[0]!).singletonWord
            exact RawPart09009_boundary b hb hpos hactive
      ·
        by_cases h12 : p<12
        ·
          by_cases h11 : p<11
          ·
            have he : p=10 := by omega
            subst p
            change ((if b=0 then rawPart09010Previous else rawPart09010Lookup (b-1))[255]!).singletonWord<((rawPart09010Lookup b)[0]!).singletonWord
            exact RawPart09010_boundary b hb hpos hactive
          ·
            have he : p=11 := by omega
            subst p
            change ((if b=0 then rawPart09011Previous else rawPart09011Lookup (b-1))[255]!).singletonWord<((rawPart09011Lookup b)[0]!).singletonWord
            exact RawPart09011_boundary b hb hpos hactive
        ·
          by_cases h13 : p<13
          ·
            have he : p=12 := by omega
            subst p
            change ((if b=0 then rawPart09012Previous else rawPart09012Lookup (b-1))[255]!).singletonWord<((rawPart09012Lookup b)[0]!).singletonWord
            exact RawPart09012_boundary b hb hpos hactive
          ·
            have he : p=13 := by omega
            subst p
            change ((if b=0 then rawPart09013Previous else rawPart09013Lookup (b-1))[255]!).singletonWord<((rawPart09013Lookup b)[0]!).singletonWord
            exact RawPart09013_boundary b hb hpos hactive
  ·
    by_cases h21 : p<21
    ·
      by_cases h17 : p<17
      ·
        by_cases h15 : p<15
        ·
          have he : p=14 := by omega
          subst p
          change ((if b=0 then rawPart09014Previous else rawPart09014Lookup (b-1))[255]!).singletonWord<((rawPart09014Lookup b)[0]!).singletonWord
          exact RawPart09014_boundary b hb hpos hactive
        ·
          by_cases h16 : p<16
          ·
            have he : p=15 := by omega
            subst p
            change ((if b=0 then rawPart09015Previous else rawPart09015Lookup (b-1))[255]!).singletonWord<((rawPart09015Lookup b)[0]!).singletonWord
            exact RawPart09015_boundary b hb hpos hactive
          ·
            have he : p=16 := by omega
            subst p
            change ((if b=0 then rawPart09016Previous else rawPart09016Lookup (b-1))[255]!).singletonWord<((rawPart09016Lookup b)[0]!).singletonWord
            exact RawPart09016_boundary b hb hpos hactive
      ·
        by_cases h19 : p<19
        ·
          by_cases h18 : p<18
          ·
            have he : p=17 := by omega
            subst p
            change ((if b=0 then rawPart09017Previous else rawPart09017Lookup (b-1))[255]!).singletonWord<((rawPart09017Lookup b)[0]!).singletonWord
            exact RawPart09017_boundary b hb hpos hactive
          ·
            have he : p=18 := by omega
            subst p
            change ((if b=0 then rawPart09018Previous else rawPart09018Lookup (b-1))[255]!).singletonWord<((rawPart09018Lookup b)[0]!).singletonWord
            exact RawPart09018_boundary b hb hpos hactive
        ·
          by_cases h20 : p<20
          ·
            have he : p=19 := by omega
            subst p
            change ((if b=0 then rawPart09019Previous else rawPart09019Lookup (b-1))[255]!).singletonWord<((rawPart09019Lookup b)[0]!).singletonWord
            exact RawPart09019_boundary b hb hpos hactive
          ·
            have he : p=20 := by omega
            subst p
            change ((if b=0 then rawPart09020Previous else rawPart09020Lookup (b-1))[255]!).singletonWord<((rawPart09020Lookup b)[0]!).singletonWord
            exact RawPart09020_boundary b hb hpos hactive
    ·
      by_cases h25 : p<25
      ·
        by_cases h23 : p<23
        ·
          by_cases h22 : p<22
          ·
            have he : p=21 := by omega
            subst p
            change ((if b=0 then rawPart09021Previous else rawPart09021Lookup (b-1))[255]!).singletonWord<((rawPart09021Lookup b)[0]!).singletonWord
            exact RawPart09021_boundary b hb hpos hactive
          ·
            have he : p=22 := by omega
            subst p
            change ((if b=0 then rawPart09022Previous else rawPart09022Lookup (b-1))[255]!).singletonWord<((rawPart09022Lookup b)[0]!).singletonWord
            exact RawPart09022_boundary b hb hpos hactive
        ·
          by_cases h24 : p<24
          ·
            have he : p=23 := by omega
            subst p
            change ((if b=0 then rawPart09023Previous else rawPart09023Lookup (b-1))[255]!).singletonWord<((rawPart09023Lookup b)[0]!).singletonWord
            exact RawPart09023_boundary b hb hpos hactive
          ·
            have he : p=24 := by omega
            subst p
            change ((if b=0 then rawPart09024Previous else rawPart09024Lookup (b-1))[255]!).singletonWord<((rawPart09024Lookup b)[0]!).singletonWord
            exact RawPart09024_boundary b hb hpos hactive
      ·
        by_cases h27 : p<27
        ·
          by_cases h26 : p<26
          ·
            have he : p=25 := by omega
            subst p
            change ((if b=0 then rawPart09025Previous else rawPart09025Lookup (b-1))[255]!).singletonWord<((rawPart09025Lookup b)[0]!).singletonWord
            exact RawPart09025_boundary b hb hpos hactive
          ·
            have he : p=26 := by omega
            subst p
            change ((if b=0 then rawPart09026Previous else rawPart09026Lookup (b-1))[255]!).singletonWord<((rawPart09026Lookup b)[0]!).singletonWord
            exact RawPart09026_boundary b hb hpos hactive
        ·
          by_cases h28 : p<28
          ·
            have he : p=27 := by omega
            subst p
            change ((if b=0 then rawPart09027Previous else rawPart09027Lookup (b-1))[255]!).singletonWord<((rawPart09027Lookup b)[0]!).singletonWord
            exact RawPart09027_boundary b hb hpos hactive
          ·
            have he : p=28 := by omega
            subst p
            change ((if b=0 then rawPart09028Previous else rawPart09028Lookup (b-1))[255]!).singletonWord<((rawPart09028Lookup b)[0]!).singletonWord
            exact RawPart09028_boundary b hb hpos hactive

theorem rawFamily09_previous_eq (p : Nat) (hp0 : 0<p) (hactive : 256*(32*p)<230230) : rawFamily09Parts (p-1) 31=rawFamily09Previous p := by
  have hp : p<29 := by omega
  by_cases h14 : p<14
  ·
    by_cases h7 : p<7
    ·
      by_cases h3 : p<3
      ·
        by_cases h1 : p<1
        ·
          have he : p=0 := by omega
          subst p
          omega
        ·
          by_cases h2 : p<2
          ·
            have he : p=1 := by omega
            subst p
            change rawPart09000Lookup 31=rawPart09001Previous
            rfl
          ·
            have he : p=2 := by omega
            subst p
            change rawPart09001Lookup 31=rawPart09002Previous
            rfl
      ·
        by_cases h5 : p<5
        ·
          by_cases h4 : p<4
          ·
            have he : p=3 := by omega
            subst p
            change rawPart09002Lookup 31=rawPart09003Previous
            rfl
          ·
            have he : p=4 := by omega
            subst p
            change rawPart09003Lookup 31=rawPart09004Previous
            rfl
        ·
          by_cases h6 : p<6
          ·
            have he : p=5 := by omega
            subst p
            change rawPart09004Lookup 31=rawPart09005Previous
            rfl
          ·
            have he : p=6 := by omega
            subst p
            change rawPart09005Lookup 31=rawPart09006Previous
            rfl
    ·
      by_cases h10 : p<10
      ·
        by_cases h8 : p<8
        ·
          have he : p=7 := by omega
          subst p
          change rawPart09006Lookup 31=rawPart09007Previous
          rfl
        ·
          by_cases h9 : p<9
          ·
            have he : p=8 := by omega
            subst p
            change rawPart09007Lookup 31=rawPart09008Previous
            rfl
          ·
            have he : p=9 := by omega
            subst p
            change rawPart09008Lookup 31=rawPart09009Previous
            rfl
      ·
        by_cases h12 : p<12
        ·
          by_cases h11 : p<11
          ·
            have he : p=10 := by omega
            subst p
            change rawPart09009Lookup 31=rawPart09010Previous
            rfl
          ·
            have he : p=11 := by omega
            subst p
            change rawPart09010Lookup 31=rawPart09011Previous
            rfl
        ·
          by_cases h13 : p<13
          ·
            have he : p=12 := by omega
            subst p
            change rawPart09011Lookup 31=rawPart09012Previous
            rfl
          ·
            have he : p=13 := by omega
            subst p
            change rawPart09012Lookup 31=rawPart09013Previous
            rfl
  ·
    by_cases h21 : p<21
    ·
      by_cases h17 : p<17
      ·
        by_cases h15 : p<15
        ·
          have he : p=14 := by omega
          subst p
          change rawPart09013Lookup 31=rawPart09014Previous
          rfl
        ·
          by_cases h16 : p<16
          ·
            have he : p=15 := by omega
            subst p
            change rawPart09014Lookup 31=rawPart09015Previous
            rfl
          ·
            have he : p=16 := by omega
            subst p
            change rawPart09015Lookup 31=rawPart09016Previous
            rfl
      ·
        by_cases h19 : p<19
        ·
          by_cases h18 : p<18
          ·
            have he : p=17 := by omega
            subst p
            change rawPart09016Lookup 31=rawPart09017Previous
            rfl
          ·
            have he : p=18 := by omega
            subst p
            change rawPart09017Lookup 31=rawPart09018Previous
            rfl
        ·
          by_cases h20 : p<20
          ·
            have he : p=19 := by omega
            subst p
            change rawPart09018Lookup 31=rawPart09019Previous
            rfl
          ·
            have he : p=20 := by omega
            subst p
            change rawPart09019Lookup 31=rawPart09020Previous
            rfl
    ·
      by_cases h25 : p<25
      ·
        by_cases h23 : p<23
        ·
          by_cases h22 : p<22
          ·
            have he : p=21 := by omega
            subst p
            change rawPart09020Lookup 31=rawPart09021Previous
            rfl
          ·
            have he : p=22 := by omega
            subst p
            change rawPart09021Lookup 31=rawPart09022Previous
            rfl
        ·
          by_cases h24 : p<24
          ·
            have he : p=23 := by omega
            subst p
            change rawPart09022Lookup 31=rawPart09023Previous
            rfl
          ·
            have he : p=24 := by omega
            subst p
            change rawPart09023Lookup 31=rawPart09024Previous
            rfl
      ·
        by_cases h27 : p<27
        ·
          by_cases h26 : p<26
          ·
            have he : p=25 := by omega
            subst p
            change rawPart09024Lookup 31=rawPart09025Previous
            rfl
          ·
            have he : p=26 := by omega
            subst p
            change rawPart09025Lookup 31=rawPart09026Previous
            rfl
        ·
          by_cases h28 : p<28
          ·
            have he : p=27 := by omega
            subst p
            change rawPart09026Lookup 31=rawPart09027Previous
            rfl
          ·
            have he : p=28 := by omega
            subst p
            change rawPart09027Lookup 31=rawPart09028Previous
            rfl

def rawFamily09_checkedParts : CheckedParts (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) 230230 rawFamily09Parts rawFamily09Previous where
  checked := rawFamily09_parts_checked
  size := rawFamily09_parts_size
  boundary := rawFamily09_parts_boundary
  previous_eq := rawFamily09_previous_eq

theorem rawFamily09_stream : CheckedStream 230230 (joinedBlocks rawFamily09Parts) (recordCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9)) (fun r => r.singletonWord) :=
  checked_stream_of_parts _ _ _ _ _ _ rawFamily09_checkedParts

theorem rawFamily09_accepted : AcceptedFrame (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) 230230 (fun i => FiniteCertificateBlocks.get (joinedBlocks rawFamily09Parts) i.val) := by
  have hN : (getRawFrame 9).expectedLength=230230 := by decide +kernel
  have hs : CheckedStream (getRawFrame 9).expectedLength (joinedBlocks rawFamily09Parts) (recordCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9)) (fun r => r.singletonWord) := by
    rw [hN]
    exact rawFamily09_stream
  have h := accepted_frame_of_stream 9 (by decide) targetLengths[9]! (getNormalizedTarget 9) (joinedBlocks rawFamily09Parts) hs
  exact accepted_frame_length_transfer (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9)
    (FiniteCertificateBlocks.get (joinedBlocks rawFamily09Parts)) hN h

#print axioms rawFamily09_stream
#print axioms rawFamily09_accepted

end TanukiP62.RawSyndromeCover.CertificateData
