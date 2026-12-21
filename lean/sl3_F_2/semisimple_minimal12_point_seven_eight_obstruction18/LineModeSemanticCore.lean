import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeFactorizations
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseConstraintZeroRowsEncoded

namespace Sl3Rank.Sl3.Sem12SevenEightLineModes
open Matrix Finset Bits MinimalLive Sem12SevenEightBaseDomains
  Sem12SevenEightLineRows Sem12SevenEightLineCapacityFloors Sem12DerivedFullDomains

/-- Base membership and chosen physical lines supply zero rows on exactly
the original full vector, without taking its quotient or dropping lifts. -/
theorem original_full_mode_raw_rows_zero (n : Fin 5670) (t : Fin 12)
    (v : Fin 8 → F2)
    (hbase : v∈fullBaseSpan (remainingProfile (modeCase n))
      (remainingNearChoice (modeCase n)) (modeSide n) t)
    (hlines : ∀ k,triggerEnabled (modeCase n) t k=true → modeCode n k=0 ∨
      FlagSlack.rows (Sem12SevenEightFLAGLines.literalFLAG
        (triggerPhysicalPoint (modeCase n) k))*ᵥv=0 ∨
      FlagSlack.rows (Sem12SevenEightFLAGLines.literalFLAG
        (triggerPhysicalPoint (modeCase n) k))*ᵥv=vec 4 (modeCode n k).val) :
    ∀ row∈modeRawRows n t,v ⬝ᵥvec 8 row=0 := by
  apply original_constraint_rows_zero
  · intro j
    rw [all150_line_original_constraint_rows,all15_line_base_context_ids]
    exact full_base_factor_constraint_rows_zero _ v hbase j
  · exact hlines

/-- The unit rows are a separating family for the complete original vector. -/
theorem original_full_mode_zero_factor (n : Fin 5670) (hcheck : ModeFiniteCheck n)
    (hkind : modeKind n=0) (v : Fin 8 → F2)
    (hraw : ∀ row∈modeRawRows n (modeZeroSlot n),v ⬝ᵥvec 8 row=0) : v=0 := by
  ext j
  have hh:=zero_evaluation_of_original_constraint_span _ v hraw (2^j.val) (hcheck.1 hkind j)
  simpa only [Sl3Rank.BinaryMinor.vec_two_pow_single,dotProduct_single,mul_one,Pi.zero_apply] using hh

/-- The exact factorization and raw-row containment retain the full column
space, including every original invisible coordinate. -/
theorem original_full_mode_domain_membership (n : Fin 5670) (hcheck : ModeFiniteCheck n)
    (hkind : modeKind n=2) (t : Fin 12) (v : Fin 8 → F2)
    (hraw : ∀ row∈modeRawRows n t,v ⬝ᵥvec 8 row=0) :
    v∈lineFullSpan (modeDomainId n t) := by
  have hh:=full_original_factor_mem_derived_domain
    (lineDomainB (modeDomainId n t)) (lineDomainL (modeDomainId n t))
    (lineDomainR (modeDomainId n t)) (lineCRowCodes (modeDomainId n t))
    (all150_line_domain_full_factorizations (modeDomainId n t))
    (modeRawRows n t) (hcheck.2.2 hkind t) v hraw
  simpa only [all150_line_domain_basis_columns,lineFullSpan] using hh

/-- The cut lower bound and dead columns belong to the same full original
family. All outside and unselected terms remain in its live count. -/
theorem original_full_mode_live_capacity_impossible {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 64))=12) (e : Fin 12 ↪ Fin r)
    (n : Fin 5670) (hcheck : ModeFiniteCheck n) (hkind : modeKind n=1)
    (hraw : ∀ t,∀ row∈modeRawRows n t,
      (if modeSide n then D.a (e t) else D.c (e t)) ⬝ᵥvec 8 row=0) : False := by
  let f:=if modeSide n then D.a else D.c
  have hraw' (t : Fin 12) : ∀ row∈modeRawRows n t,f (e t) ⬝ᵥvec 8 row=0 := by
    cases hs : modeSide n <;> simpa only [f,hs,Bool.false_eq_true,ite_false,ite_true] using hraw t
  have hZ : ∀ t∈modeDeadSlots n,∀ w∈lineCapacitySpace (modeCut n),f (e t) ⬝ᵥw=0 := by
    intro t ht w hw
    apply (vanish_spanL_iff (f (e t)) (lineCapacityRows (modeCut n))).2 ?_ w hw
    intro row hrow
    exact zero_evaluation_of_original_constraint_span _ (f (e t)) (hraw' t) row
      ((hcheck.2.1 hkind).2 t ht row hrow)
  have hlo : lineCapacityLower (modeCut n)≤subspaceLive f (lineCapacitySpace (modeCut n)) := by
    have hh:=all30_line_capacity_cut_outer_lives hr D hD hl (modeCut n)
    cases hs : modeSide n
    · simpa only [f,hs,Bool.false_eq_true,ite_false] using hh.2
    · simpa only [f,hs,ite_true] using hh.1
  have hroom : r<lineCapacityLower (modeCut n)+(modeDeadSlots n).card := by
    have hh:=(hcheck.2.1 hkind).1
    omega
  exact Sl3Rank.Sem12DomainLiveBounds.impossible_of_many_dead_selected
    f e (modeDeadSlots n) (lineCapacitySpace (modeCut n)) hZ hlo hroom

end Sl3Rank.Sl3.Sem12SevenEightLineModes
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.original_full_mode_raw_rows_zero
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.original_full_mode_zero_factor
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.original_full_mode_domain_membership
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.original_full_mode_live_capacity_impossible
