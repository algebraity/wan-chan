import P_6_2.output_graph_branch_cover_verification.CommonMaskData
import Lean.Elab.Tactic.Decide
namespace TanukiP62.OutputGraphBranchCover.CommonMasks
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def fixedMaskFastBlock00 : Array Nat := #[63,33,5,3,3,5,33,63,33,33,1,1,1,1,33,33,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,33,33,1,1,1,1,33,33,33,33,1,1,1,1,33,33,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock01 : Array Nat := #[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock02 : Array Nat := #[3,1,1,3,3,1,1,3,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,5,1,5,1,1,5,1,5,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock03 : Array Nat := #[33,33,1,1,1,1,33,33,33,33,1,1,1,1,33,33,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,33,33,1,1,1,1,33,33,33,33,1,1,1,1,33,33,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock04 : Array Nat := #[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,5,1,5,1,1,5,1,5,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock05 : Array Nat := #[3,1,1,3,3,1,1,3,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock06 : Array Nat := #[5,1,5,1,1,5,1,5,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock07 : Array Nat := #[3,1,1,3,3,1,1,3,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock08 : Array Nat := #[5,1,5,1,1,5,1,5,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3,1,1,3,3,1,1,3,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock09 : Array Nat := #[33,33,1,1,1,1,33,33,33,33,1,1,1,1,33,33,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,33,33,1,1,1,1,33,33,33,33,1,1,1,1,33,33,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock10 : Array Nat := #[33,33,1,1,1,1,33,33,33,33,1,1,1,1,33,33,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,63,33,5,3,3,5,33,63,33,33,1,1,1,1,33,33,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock11 : Array Nat := #[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock12 : Array Nat := #[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,5,1,5,1,1,5,1,5,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock13 : Array Nat := #[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3,1,1,3,3,1,1,3,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock14 : Array Nat := #[5,1,5,1,1,5,1,5,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock15 : Array Nat := #[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3,1,1,3,3,1,1,3,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock16 : Array Nat := #[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3,1,1,3,3,1,1,3,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock17 : Array Nat := #[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,5,1,5,1,1,5,1,5]
def fixedMaskFastBlock18 : Array Nat := #[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3,1,1,3,3,1,1,3,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock19 : Array Nat := #[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,5,1,5,1,1,5,1,5,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock20 : Array Nat := #[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock21 : Array Nat := #[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3,1,1,3,3,1,1,3,5,1,5,1,1,5,1,5,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock22 : Array Nat := #[1,1,1,1,1,1,1,1,1,1,1,25,25,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock23 : Array Nat := #[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3,1,1,3,3,1,1,3,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,5,1,5,1,1,5,1,5]
def fixedMaskFastBlock24 : Array Nat := #[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3,1,1,3,3,1,1,3,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock25 : Array Nat := #[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,5,1,5,1,1,5,1,5]
def fixedMaskFastBlock26 : Array Nat := #[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3,1,1,3,3,1,1,3,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock27 : Array Nat := #[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,5,1,5,1,1,5,1,5,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock28 : Array Nat := #[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,25,25,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock29 : Array Nat := #[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,5,1,5,1,1,5,1,5,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3,1,1,3,3,1,1,3,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock30 : Array Nat := #[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
def fixedMaskFastBlock31 : Array Nat := #[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3,1,1,3,3,1,1,3,5,1,5,1,1,5,1,5]
def fixedMaskFastBlock (i : Nat) : Array Nat :=
  if i < 32 then (if i < 16 then (if i < 8 then (if i < 4 then (if i < 2 then (if i < 1 then fixedMaskFastBlock00 else fixedMaskFastBlock01) else (if i < 3 then fixedMaskFastBlock02 else fixedMaskFastBlock03)) else (if i < 6 then (if i < 5 then fixedMaskFastBlock04 else fixedMaskFastBlock05) else (if i < 7 then fixedMaskFastBlock06 else fixedMaskFastBlock07))) else (if i < 12 then (if i < 10 then (if i < 9 then fixedMaskFastBlock08 else fixedMaskFastBlock09) else (if i < 11 then fixedMaskFastBlock10 else fixedMaskFastBlock11)) else (if i < 14 then (if i < 13 then fixedMaskFastBlock12 else fixedMaskFastBlock13) else (if i < 15 then fixedMaskFastBlock14 else fixedMaskFastBlock15)))) else (if i < 24 then (if i < 20 then (if i < 18 then (if i < 17 then fixedMaskFastBlock16 else fixedMaskFastBlock17) else (if i < 19 then fixedMaskFastBlock18 else fixedMaskFastBlock19)) else (if i < 22 then (if i < 21 then fixedMaskFastBlock20 else fixedMaskFastBlock21) else (if i < 23 then fixedMaskFastBlock22 else fixedMaskFastBlock23))) else (if i < 28 then (if i < 26 then (if i < 25 then fixedMaskFastBlock24 else fixedMaskFastBlock25) else (if i < 27 then fixedMaskFastBlock26 else fixedMaskFastBlock27)) else (if i < 30 then (if i < 29 then fixedMaskFastBlock28 else fixedMaskFastBlock29) else (if i < 31 then fixedMaskFastBlock30 else fixedMaskFastBlock31))))) else #[]
def getFixedMaskFast (v : Nat) : Nat :=
  (fixedMaskFastBlock (v/64)).getD (v%64) 0
def fixedGetterBlockCheck (b : Nat) : Bool :=
  (List.range 32).all (fun r => getFixedMaskFast (32*b+r)==fixedMasks[32*b+r]!)
end TanukiP62.OutputGraphBranchCover.CommonMasks
