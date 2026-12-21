import T_7_2.odd_output_rank_10.Core

open scoped BigOperators Matrix
namespace TanukiT72.OddOutputRankTen
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem tight_factors {S : Type*} [Fintype S] [DecidableEq S]
    (B : Matrix (Fin 6) S F2) (C : Matrix S (Fin 6) F2)
    (ht : (B*C).rank=Fintype.card S) :
    ∃ L : Matrix S (Fin 6) F2, ∃ D : Matrix (Fin 6) S F2,
      L*B=1 ∧ C*D=1 ∧ C=L*(B*C) ∧ B=(B*C)*D := by
  obtain ⟨L,hL⟩ := AlternatingOutputCoupling.independent_columns_left_inverse B
    (AlternatingOutputCoupling.rank_tight_independent B C ht)
  have htt : (C.transpose*B.transpose).rank=Fintype.card S := by
    rw [← Matrix.transpose_mul,Matrix.rank_transpose]; exact ht
  obtain ⟨E,hE⟩ := AlternatingOutputCoupling.independent_columns_left_inverse C.transpose
    (AlternatingOutputCoupling.rank_tight_independent C.transpose B.transpose htt)
  have hD : C*E.transpose=1 := by
    have hh := congrArg Matrix.transpose hE
    simpa only [Matrix.transpose_mul,Matrix.transpose_transpose,Matrix.transpose_one] using hh
  refine ⟨L,E.transpose,hL,hD,?_,?_⟩
  · rw [← Matrix.mul_assoc,hL,Matrix.one_mul]
  · rw [Matrix.mul_assoc,hD,Matrix.mul_one]

theorem tight_column_zero {S : Type*} [Fintype S] [DecidableEq S]
    (B : Matrix (Fin 6) S F2) (C : Matrix S (Fin 6) F2)
    (ht : (B*C).rank=Fintype.card S) (i : Fin 6)
    (hz : ∀ j, (B*C) i j=0) : ∀ s, B i s=0 := by
  obtain ⟨L,D,_,_,_,hB⟩ := tight_factors B C ht
  intro s
  rw [hB,Matrix.mul_apply]
  simp [hz]
theorem tight_row_zero {S : Type*} [Fintype S] [DecidableEq S]
    (B : Matrix (Fin 6) S F2) (C : Matrix S (Fin 6) F2)
    (ht : (B*C).rank=Fintype.card S) (j : Fin 6)
    (hz : ∀ i, (B*C) i j=0) : ∀ s, C s j=0 := by
  obtain ⟨L,D,_,_,hC,_⟩ := tight_factors B C ht
  intro s
  rw [hC,Matrix.mul_apply]
  simp [hz]

theorem invertible_constituent_pairing {S : Type*} [Fintype S] [DecidableEq S]
    (B : Matrix (Fin 6) S F2) (C : Matrix S (Fin 6) F2)
    (X : Matrix (Fin 6) (Fin 6) F2)
    (ht : (B*C).rank=Fintype.card S) (hx : (B*C)*X=1) : C*X*B=1 := by
  obtain ⟨L,hL⟩ := AlternatingOutputCoupling.independent_columns_left_inverse B
    (AlternatingOutputCoupling.rank_tight_independent B C ht)
  calc
    C*X*B = (L*B)*(C*X*B) := by rw [hL,Matrix.one_mul]
    _ = L*((B*C)*X)*B := by simp only [Matrix.mul_assoc]
    _ = 1 := by rw [hx,Matrix.mul_one,hL]

theorem invertible_pairing_eval {S : Type*} [Fintype S] [DecidableEq S]
    (B : Matrix (Fin 6) S F2) (C : Matrix S (Fin 6) F2)
    (X : Matrix (Fin 6) (Fin 6) F2)
    (ht : (B*C).rank=Fintype.card S) (hx : (B*C)*X=1) (s : S) :
    C s ⬝ᵥ (X *ᵥ fun i => B i s)=1 := by
  have hp := invertible_constituent_pairing B C X ht hx
  rw [Matrix.mul_assoc] at hp
  have he := congrFun (congrFun hp s) s
  simpa [Matrix.mul_apply,Matrix.one_apply,Matrix.mulVec,dotProduct] using he

theorem nonunit_constituent {S : Type*} [Fintype S] (q : Fin 7)
    (u v : S → Input) (w : S → Output) (h : CoefficientExact u v w)
    (hq : q.val < 3) (ht : Fintype.card (Active q w)=AlternatingOutputCoupling.sliceBound q)
    (s : Active q w) :
    (∀ i : Fin 6, 4 ≤ i.val → u s.val i=0) ∧
    (∀ j : Fin 6, j.val < 2 → v s.val (reverse j)=0) := by
  classical
  have hf := active_factorization q u v w h
  have hr : (columns q u w * rows q v w).rank=Fintype.card (Active q w) := by
    rw [← hf,op_rank,ht]
  constructor
  · intro i hi
    exact tight_column_zero _ _ hr i (fun j => by rw [← hf]; exact nonunit_rows_zero q i j hq hi) s
  · intro j hj
    exact tight_row_zero _ _ hr j (fun i => by rw [← hf]; exact nonunit_cols_zero q i j hq hj) s

theorem square_constituent {S : Type*} [Fintype S]
    (u v : S → Input) (w : S → Output) (h : CoefficientExact u v w)
    (ht : Fintype.card (Active 0 w)=2) (s : Active 0 w) :
    (∀ i : Fin 6, 2 ≤ i.val → u s.val i=0) ∧
    (∀ j : Fin 6, j.val < 4 → v s.val (reverse j)=0) := by
  classical
  have hf := active_factorization 0 u v w h
  have hr : (columns 0 u w * rows 0 v w).rank=Fintype.card (Active 0 w) := by
    rw [← hf,op_rank,ht]; rfl
  constructor
  · intro i hi
    exact tight_column_zero _ _ hr i (fun j => by rw [← hf]; exact square_rows_zero i j hi) s
  · intro j hj
    exact tight_row_zero _ _ hr j (fun i => by rw [← hf]; exact square_cols_zero i j hj) s

theorem rank_tight_incompatible {S : Type*} [Fintype S] (q : Fin 7)
    (u v : S → Input) (w : S → Output) (h : CoefficientExact u v w)
    (hq : 3 ≤ q.val) (h0 : Fintype.card (Active 0 w)=2)
    (ht : Fintype.card (Active q w)=6) (s : S)
    (hs0 : eval 0 (w s)=1) (hsq : eval q (w s)=1) : False := by
  classical
  obtain ⟨hu,hv⟩ := square_constituent u v w h h0 ⟨s,hs0⟩
  have hf := active_factorization q u v w h
  have hr : (columns q u w * rows q v w).rank=Fintype.card (Active q w) := by
    rw [← hf,op_rank,ht]
    have hb : AlternatingOutputCoupling.sliceBound q=6 := by
      fin_cases q <;> simp_all [AlternatingOutputCoupling.sliceBound]
    exact hb
  have hfix : unitInverse q *ᵥ u s = u s := by
    funext i
    change (∑ j : Fin 6, unitInverse q i j * u s j)=u s i
    have hh : (∑ j : Fin 6, unitInverse q i j * u s j)=
        ∑ j : Fin 6, (1 : Matrix (Fin 6) (Fin 6) F2) i j * u s j := by
      apply Finset.sum_congr rfl
      intro j _
      by_cases hj : j.val < 2
      · rw [inverse_socle q i j hq hj]
      · rw [hu j (by omega),mul_zero,mul_zero]
    rw [hh]
    exact congrFun (Matrix.one_mulVec (u s)) i
  have he' : (∑ i : Fin 6, v s (reverse i) * (unitInverse q *ᵥ u s) i)=1 := by
    exact invertible_pairing_eval (columns q u w) (rows q v w) (unitInverse q) hr
      (by rw [← hf]; exact (unit_inverse q hq).1) ⟨s,hsq⟩

  rw [hfix] at he'
  have hz : (∑ i : Fin 6, v s (reverse i) * u s i)=0 := by
    apply Finset.sum_eq_zero
    intro i _
    by_cases hi : i.val < 2
    · rw [hv i (by omega),zero_mul]
    · rw [hu i (by omega),mul_zero]
  rw [hz] at he'
  exact zero_ne_one he'

#print axioms tight_factors
#print axioms invertible_constituent_pairing
#print axioms nonunit_constituent
#print axioms square_constituent
#print axioms rank_tight_incompatible
end
end TanukiT72.OddOutputRankTen
