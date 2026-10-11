import C_6_2.pure_crt_factor_constraints.GlobalData

namespace TanukiC62.PureCRT.Certificate

noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- All global minors have the stated genuine field inverse. -/
theorem global_inverses_exact : ∀ m : Fin 64, globalStored m * globalInverse m = 1 := by decide

/-- These global minors are actual quotient multiplication submatrices. -/
theorem global_actual_minors : ∀ m : Fin 64,
    (Contraction.matrix (maskVector m.val)).submatrix (globalRow m) (globalCol m) =
      globalStored m := by decide

/-- Every direct parameter family maps to the claimed genuine quotient element. -/
theorem embeddings_exact : ∀ c : Fin 46, ∀ a : Fin 16,
    embedded c a = maskVector (targetMask c a).val := by decide

/-- Its rank lower bound agrees with the globally certified minor size. -/
theorem lower_matches_global : ∀ c : Fin 46, ∀ a : Fin 16,
    lower c a = globalLower (targetMask c a) := by decide

/-- Every one of the690 requested lower-rank bounds is verified. -/
theorem lower_rank (c : Fin 46) (a : Fin 16) :
    lower c a ≤ (Contraction.matrix (embedded c a)).rank := by
  rw [embeddings_exact, lower_matches_global]
  apply Contraction.minor_rank_lower _ (globalRow (targetMask c a))
    (globalCol (targetMask c a)) (globalInverse (targetMask c a))
  rw [global_actual_minors]
  exact global_inverses_exact (targetMask c a)

#print axioms global_inverses_exact
#print axioms global_actual_minors
#print axioms embeddings_exact
#print axioms lower_rank

end

end TanukiC62.PureCRT.Certificate
