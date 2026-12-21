import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.EncodedRows
import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.CommonPoint

namespace Sl3Rank.Sl3.Sem12SlotMinors
open Matrix Finset Bits BinaryMinor CodeTightDomains
set_option maxHeartbeats 4000000

def diagonalValue (U V : Fin 12 → Fin 5 → Fin 8 → F2)
    (y : Fin 8 → F2) (slot : Fin 12) (p : Fin 300) : F2 :=
  let z := slotEquiv.symm p
  if z.1=slot then (U z.1 z.2.1 ⬝ᵥ y)*(V z.1 z.2.2 ⬝ᵥ y) else 0

/-- A diagonal equation is about one original slot, with all full factor
coordinates and the original ordinary product vector retained. -/
theorem original_full_factor_diagonal_row
    (U V : Fin 12 → Fin 5 → Fin 8 → F2) (a c : Fin 12 → Fin 5 → F2)
    (af cf : Fin 12 → Fin 8 → F2)
    (ha : ∀ t,∑ j,a t j • U t j=af t) (hc : ∀ t,∑ j,c t j • V t j=cf t)
    (y : Fin 8 → F2) (slot : Fin 12) (row : ℕ)
    (hrow : ∀ p : Fin 300,bitF row p.val=diagonalValue U V y slot p)
    (hdiag : (af slot ⬝ᵥ y)*(cf slot ⬝ᵥ y)=1) :
    rowEquation (originalProducts a c) row 1 := by
  unfold rowEquation
  change (∑ p : Fin 300,bitF row p.val*originalProducts a c p)=1
  simp_rw [hrow]
  calc
    (∑ p : Fin 300,diagonalValue U V y slot p*originalProducts a c p)=
        ∑ z : Fin 12 × Fin 5 × Fin 5,
          diagonalValue U V y slot (slotEquiv z)*originalProducts a c (slotEquiv z) :=
      (Fintype.sum_equiv slotEquiv _ _ (fun _ => rfl)).symm
    _=∑ j : Fin 5,∑ k : Fin 5,
        ((U slot j ⬝ᵥ y)*(V slot k ⬝ᵥ y))*(a slot j*c slot k) := by
      simp only [Fintype.sum_prod_type,diagonalValue,Equiv.symm_apply_apply,
        slotEquiv_apply,originalProducts_slotIndex]
      simp
    _=(af slot ⬝ᵥ y)*(cf slot ⬝ᵥ y) := by
      rw [← ha slot,← hc slot]
      simp only [sum_dotProduct,smul_dotProduct,smul_eq_mul,Finset.sum_mul,Finset.mul_sum]
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro j hj
      apply Finset.sum_congr rfl
      intro k hk
      ring
    _=1 := hdiag

def packedDiagonalRow (U V : Fin 12 → Fin 5 → ℕ) (y : ℕ) (slot : Fin 12) : ℕ :=
  packBits 300 (fun p => if hp : p<300 then decide
    (diagonalValue (fun t j => vec 8 (U t j)) (fun t j => vec 8 (V t j))
      (vec 8 y) slot ⟨p,hp⟩=1) else false)

theorem packedDiagonalRow_correct (U V : Fin 12 → Fin 5 → ℕ)
    (y : ℕ) (slot : Fin 12) (p : Fin 300) :
    bitF (packedDiagonalRow U V y slot) p.val=
      diagonalValue (fun t j => vec 8 (U t j)) (fun t j => vec 8 (V t j)) (vec 8 y) slot p := by
  unfold packedDiagonalRow bitF
  rw [testBit_packBits]
  simp only [decide_eq_true p.isLt,Bool.true_and,dite_eq_left p.isLt]
  rcases F2.eq_zero_or_eq_one (diagonalValue (fun t j => vec 8 (U t j))
    (fun t j => vec 8 (V t j)) (vec 8 y) slot p) with hz | ho
  · simp only [hz,zero_ne_one,decide_false,Bool.false_eq_true,ite_false]
  · simp only [ho,decide_true,ite_true]

theorem original_full_factor_packed_diagonal_row
    (U V : Fin 12 → Fin 5 → ℕ) (a c : Fin 12 → Fin 5 → F2)
    (af cf : Fin 12 → Fin 8 → F2)
    (ha : ∀ t,∑ j,a t j • vec 8 (U t j)=af t)
    (hc : ∀ t,∑ j,c t j • vec 8 (V t j)=cf t)
    (y : ℕ) (slot : Fin 12)
    (hdiag : (af slot ⬝ᵥ vec 8 y)*(cf slot ⬝ᵥ vec 8 y)=1) :
    rowEquation (originalProducts a c) (packedDiagonalRow U V y slot) 1 :=
  original_full_factor_diagonal_row (fun t j => vec 8 (U t j)) (fun t j => vec 8 (V t j))
    a c af cf ha hc (vec 8 y) slot _ (packedDiagonalRow_correct U V y slot) hdiag

/-- The extra diagonal premises follow from the actual full decomposition
at the same physical common point; no normalized matrix completion is assumed. -/
theorem original_common_point_diagonal_value
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (R : Finset (Fin r)) (hR : R.card=6) (y : Fin 8 → F2)
    (hyRank : (tau.contract1 y).rank=4)
    (hA : Sem12CommonPoint.firstSupport D y⊆R)
    (hC : Sem12CommonPoint.thirdSupport D y⊆R)
    (hB : 2≤(Sem12CommonPoint.middleRSupport D R y).card)
    (t : Fin r) (ht : t∈R) : (D.a t ⬝ᵥ y)*(D.c t ⬝ᵥ y)=1 := by
  obtain ⟨ha,hc⟩ := Sem12CommonPoint.original_common_point_both_supports_six D hD R hR y
    hyRank hA hC hB
  have ha1 := (Finset.mem_filter.1 (ha.symm ▸ ht)).2
  have hc1 := (Finset.mem_filter.1 (hc.symm ▸ ht)).2
  rw [ha1,hc1,mul_one]

end Sl3Rank.Sl3.Sem12SlotMinors
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.original_full_factor_diagonal_row
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.packedDiagonalRow_correct
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.original_full_factor_packed_diagonal_row
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.original_common_point_diagonal_value
