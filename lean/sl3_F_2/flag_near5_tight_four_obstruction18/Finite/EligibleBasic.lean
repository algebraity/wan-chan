import sl3_F_2.alternating_three_rankone_superspace_sizes_F2.Main
import Mathlib.Data.List.Sublists

namespace Sl3Rank.Sl3.FlagFour.Finite
open Sl3Rank.AltThree Sl3Rank.AltThree.Superspaces Bits
set_option maxRecDepth 100000
def eligibleIds : List ℕ := [49, 53, 92, 96, 123, 127, 185, 193, 235, 239, 267, 271, 337, 341, 376, 380, 407, 411, 443, 451, 459, 489, 519, 523, 556, 564, 572, 605, 631, 635, 669, 677, 685, 713, 717, 743, 782, 790, 798, 825, 829, 859, 883, 885, 887, 891, 893, 896, 915, 933, 947, 950, 951, 956, 957, 959, 983, 1007, 1011, 1021, 1029, 1035, 1043, 1045, 1047, 1050, 1175, 1235, 1271, 1341]
def eligible (j : Fin 70) : SpaceRec := getRecord (eligibleIds.getD j.val 0)
def EligibleClaim (p : SpaceRec) : Prop := (p.points.length=9 ∨ p.points.length=12) →
  6≤rankRows 9 p.points → ∃ j : Fin 70,p.points=(eligible j).points
instance (p : SpaceRec) : Decidable (EligibleClaim p) := by unfold EligibleClaim;infer_instance
end Sl3Rank.Sl3.FlagFour.Finite
