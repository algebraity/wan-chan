import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeSemanticCore
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.ConstraintRowXor

namespace Sl3Rank.Sl3.Sem12SevenEightLineModes
open Matrix Finset Bits MinimalLive Sem12OriginalRowXor
  Sem12SevenEightLineCapacityFloors

abbrev RawRowConsequence (raw : List ℕ) (target : ℕ) : Prop :=
  ∀ v : Fin 8 → F2,(∀ row∈raw,v ⬝ᵥvec 8 row=0) → v ⬝ᵥvec 8 target=0

abbrev ModeRowConsequences (n : Fin 5670) : Prop :=
  (modeKind n=0 → ∀ j : Fin 8,
    RawRowConsequence (modeRawRows n (modeZeroSlot n)) (2^j.val)) ∧
  (modeKind n=1 → 18<lineCapacityLower (modeCut n)+(modeDeadSlots n).card ∧
    ∀ t∈modeDeadSlots n,∀ row∈lineCapacityRows (modeCut n),
      RawRowConsequence (modeRawRows n t) row) ∧
  (modeKind n=2 → ∀ t : Fin 12,∀ j : Fin 8,
    RawRowConsequence (modeRawRows n t) (lineCRowCodes (modeDomainId n t) j))

abbrev ModePositiveXorControl (n : Fin 5670) (masks : Fin 12 → Fin 8 → ℕ) : Prop :=
  (modeKind n=0 → ∀ j : Fin 8,
    maskedRawXor (masks (modeZeroSlot n) j) (modeRawRows n (modeZeroSlot n))=2^j.val) ∧
  (modeKind n=1 → 18<lineCapacityLower (modeCut n)+(modeDeadSlots n).card ∧
    ∀ t∈modeDeadSlots n,∀ j : Fin 8,
      maskedRawXor (masks t j) (modeRawRows n t)=(lineCapacityRows (modeCut n)).getD j.val 0) ∧
  (modeKind n=2 → ∀ t : Fin 12,∀ j : Fin 8,
    maskedRawXor (masks t j) (modeRawRows n t)=lineCRowCodes (modeDomainId n t) j)

theorem all30_line_cut_rows_length_le_eight : ∀ j : Fin 30,
    (lineCapacityRows j).length≤8 := by decide +kernel

/-- Every finite certificate is a positive equality using only the original
listed rows; no Gaussian elimination or intrinsic-rank premise is hidden. -/
theorem mode_row_consequences_of_positive_xor (n : Fin 5670)
    (masks : Fin 12 → Fin 8 → ℕ) (hc : ModePositiveXorControl n masks) :
    ModeRowConsequences n := by
  refine ⟨?_,?_,?_⟩
  · intro hkind j v hraw
    exact zero_evaluation_of_positive_original_row_xor _ v hraw _ _ (hc.1 hkind j)
  · intro hkind
    refine ⟨(hc.2.1 hkind).1,?_⟩
    intro t ht row hrow v hraw
    obtain ⟨j,hj,hget⟩:=List.getElem_of_mem hrow
    have hj8 : j<8 := lt_of_lt_of_le hj (all30_line_cut_rows_length_le_eight (modeCut n))
    have hgetD : (lineCapacityRows (modeCut n)).getD j 0=row :=
      (List.getElem_eq_getD (h:=hj) 0).symm.trans hget
    have hx:=(hc.2.1 hkind).2 t ht ⟨j,hj8⟩
    rw [hgetD] at hx
    exact zero_evaluation_of_positive_original_row_xor _ v hraw _ _ hx
  · intro hkind t j v hraw
    exact zero_evaluation_of_positive_original_row_xor _ v hraw _ _ (hc.2.2 hkind t j)

theorem original_full_mode_zero_of_row_consequences (n : Fin 5670)
    (hc : ModeRowConsequences n) (hkind : modeKind n=0) (v : Fin 8 → F2)
    (hraw : ∀ row∈modeRawRows n (modeZeroSlot n),v ⬝ᵥvec 8 row=0) : v=0 := by
  ext j
  have hh:=hc.1 hkind j v hraw
  simpa only [Sl3Rank.BinaryMinor.vec_two_pow_single,dotProduct_single,mul_one,Pi.zero_apply] using hh

theorem original_full_mode_domain_of_row_consequences (n : Fin 5670)
    (hc : ModeRowConsequences n) (hkind : modeKind n=2) (t : Fin 12) (v : Fin 8 → F2)
    (hraw : ∀ row∈modeRawRows n t,v ⬝ᵥvec 8 row=0) :
    v∈lineFullSpan (modeDomainId n t) := by
  have hC : lineDomainC (modeDomainId n t)*ᵥv=0 := by
    ext j
    change vec 8 (lineCRowCodes (modeDomainId n t) j) ⬝ᵥv=0
    rw [dotProduct_comm]
    exact hc.2.2 hkind t j v hraw
  have hh:=Sl3Rank.Sem12FullDomainFactorization.mem_column_span_of_zero_evaluations
    (lineDomainB (modeDomainId n t)) (lineDomainL (modeDomainId n t))
    (lineDomainR (modeDomainId n t)) (lineDomainC (modeDomainId n t))
    (all150_line_domain_full_factorizations (modeDomainId n t)) v hC
  simpa only [all150_line_domain_basis_columns,lineFullSpan] using hh

theorem original_full_mode_capacity_of_row_consequences {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 64))=12) (e : Fin 12 ↪ Fin r)
    (n : Fin 5670) (hc : ModeRowConsequences n) (hkind : modeKind n=1)
    (hraw : ∀ t,∀ row∈modeRawRows n t,
      (if modeSide n then D.a (e t) else D.c (e t)) ⬝ᵥvec 8 row=0) : False := by
  let f:=if modeSide n then D.a else D.c
  have hraw' (t : Fin 12) : ∀ row∈modeRawRows n t,f (e t) ⬝ᵥvec 8 row=0 := by
    cases hs : modeSide n <;> simpa only [f,hs,Bool.false_eq_true,ite_false,ite_true] using hraw t
  have hZ : ∀ t∈modeDeadSlots n,∀ w∈lineCapacitySpace (modeCut n),f (e t) ⬝ᵥw=0 := by
    intro t ht w hw
    apply (vanish_spanL_iff (f (e t)) (lineCapacityRows (modeCut n))).2 ?_ w hw
    intro row hrow
    exact (hc.2.1 hkind).2 t ht row hrow (f (e t)) (hraw' t)
  have hlo : lineCapacityLower (modeCut n)≤subspaceLive f (lineCapacitySpace (modeCut n)) := by
    have hh:=all30_line_capacity_cut_outer_lives hr D hD hl (modeCut n)
    cases hs : modeSide n
    · simpa only [f,hs,Bool.false_eq_true,ite_false] using hh.2
    · simpa only [f,hs,ite_true] using hh.1
  have hroom : r<lineCapacityLower (modeCut n)+(modeDeadSlots n).card := by
    have hh:=(hc.2.1 hkind).1
    omega
  exact Sl3Rank.Sem12DomainLiveBounds.impossible_of_many_dead_selected
    f e (modeDeadSlots n) (lineCapacitySpace (modeCut n)) hZ hlo hroom

end Sl3Rank.Sl3.Sem12SevenEightLineModes
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.all30_line_cut_rows_length_le_eight
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.mode_row_consequences_of_positive_xor
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.original_full_mode_zero_of_row_consequences
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.original_full_mode_domain_of_row_consequences
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.original_full_mode_capacity_of_row_consequences
