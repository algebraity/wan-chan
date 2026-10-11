import C_6_2.pure_crt_factor_constraints.MaskTools

namespace TanukiC62.PureCRT.Blocking

noncomputable section

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- A clause contains -x_i when the forbidden mask bit is one, and x_i otherwise. -/
def clause (x forbidden : Fin 64) : Bool :=
  (List.finRange 6).any fun i =>
    if forbidden.val.testBit i.val then !x.val.testBit i.val else x.val.testBit i.val

theorem blocking_clause_exact : ∀ x forbidden : Fin 64,
    clause x forbidden = true ↔ x ≠ forbidden := by decide

/-- Blocking all46 forbidden masks accepts exactly the18 permitted masks. -/
def allClauses (x : Fin 64) : Bool :=
  (List.finRange 46).all fun c => clause x (Interface.excludedMask c)

theorem permitted_masks_exact : ∀ x : Fin 64,
    allClauses x = true ↔ x.val ∈ MaskTools.allowed := by decide

#print axioms permitted_masks_exact

end

end TanukiC62.PureCRT.Blocking
