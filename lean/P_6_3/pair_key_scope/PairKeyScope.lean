import P_6_3.same_color_support_rank_15.SameColorSupportData

namespace TanukiP63.PairKeyScope
noncomputable section
set_option maxHeartbeats 0

def expectedPairKeys : List Nat :=
  (List.finRange 364).flatMap fun i =>
    ((List.finRange 364).filter (fun j => decide
      (i < j ∧ SameColorSupportData.colors i = SameColorSupportData.colors j ∧
        SameColorSupportData.colors i < 4))).map (fun j => i.val*364+j.val)

def originalPairKeys : List Nat :=
  (SameColorSupportData.pairArray.map (fun p => p.key)).toList

def PairKeysComplete : Prop := originalPairKeys = expectedPairKeys

/- This separate exact key-list interface proves no field annihilation.
   Agent 2 owns the generic membership implication, Agent 3 the finite equality. -/
end
end TanukiP63.PairKeyScope
