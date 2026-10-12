import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily00AcceptedV2
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily01AcceptedV2
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily02AcceptedV2
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily03AcceptedV2
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily04AcceptedV2
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily05AcceptedV2
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily06AcceptedV2
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily07AcceptedV2
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily08AcceptedV2
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily09AcceptedV2
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily10AcceptedV2
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily11AcceptedV2
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily12AcceptedV2
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily13AcceptedV2

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def hierarchicalRawLength (f : Nat) : Nat := (#[1562275,657800,177100,33649,4845,1540,560,105,153,230230,53130,8855,1140,231] : Array Nat).getD f 0
def hierarchicalRawBlocks (f b : Nat) : Array RawChoiceRecord :=
  match f with
  | 0 => joinedBlocks rawFamily00Parts b
  | 1 => joinedBlocks rawFamily01Parts b
  | 2 => joinedBlocks rawFamily02Parts b
  | 3 => joinedBlocks rawFamily03Parts b
  | 4 => joinedBlocks rawFamily04Parts b
  | 5 => joinedBlocks rawFamily05Parts b
  | 6 => joinedBlocks rawFamily06Parts b
  | 7 => joinedBlocks rawFamily07Parts b
  | 8 => joinedBlocks rawFamily08Parts b
  | 9 => joinedBlocks rawFamily09Parts b
  | 10 => joinedBlocks rawFamily10Parts b
  | 11 => joinedBlocks rawFamily11Parts b
  | 12 => joinedBlocks rawFamily12Parts b
  | 13 => joinedBlocks rawFamily13Parts b
  | _ => #[]
def hierarchicalRawGet (f : Nat) (i : Fin (hierarchicalRawLength f)) : RawChoiceRecord := FiniteCertificateBlocks.get (hierarchicalRawBlocks f) i.val
theorem hierarchical_raw_accepted (f : Nat) (hf : f<14) : AcceptedFrame (getRawFrame f) targetLengths[f]! (getNormalizedTarget f) (hierarchicalRawLength f) (hierarchicalRawGet f) := by
  by_cases h7 : f<7
  ·
    by_cases h3 : f<3
    ·
      by_cases h1 : f<1
      ·
        have he : f=0 := by omega
        subst f
        exact rawFamily00_accepted
      ·
        by_cases h2 : f<2
        ·
          have he : f=1 := by omega
          subst f
          exact rawFamily01_accepted
        ·
          have he : f=2 := by omega
          subst f
          exact rawFamily02_accepted
    ·
      by_cases h5 : f<5
      ·
        by_cases h4 : f<4
        ·
          have he : f=3 := by omega
          subst f
          exact rawFamily03_accepted
        ·
          have he : f=4 := by omega
          subst f
          exact rawFamily04_accepted
      ·
        by_cases h6 : f<6
        ·
          have he : f=5 := by omega
          subst f
          exact rawFamily05_accepted
        ·
          have he : f=6 := by omega
          subst f
          exact rawFamily06_accepted
  ·
    by_cases h10 : f<10
    ·
      by_cases h8 : f<8
      ·
        have he : f=7 := by omega
        subst f
        exact rawFamily07_accepted
      ·
        by_cases h9 : f<9
        ·
          have he : f=8 := by omega
          subst f
          exact rawFamily08_accepted
        ·
          have he : f=9 := by omega
          subst f
          exact rawFamily09_accepted
    ·
      by_cases h12 : f<12
      ·
        by_cases h11 : f<11
        ·
          have he : f=10 := by omega
          subst f
          exact rawFamily10_accepted
        ·
          have he : f=11 := by omega
          subst f
          exact rawFamily11_accepted
      ·
        by_cases h13 : f<13
        ·
          have he : f=12 := by omega
          subst f
          exact rawFamily12_accepted
        ·
          have he : f=13 := by omega
          subst f
          exact rawFamily13_accepted
#print axioms hierarchical_raw_accepted

end TanukiP62.RawSyndromeCover.CertificateData
