import Sl3Rank.Transport

namespace Sl3Rank.CodeNormalization
open Matrix Finset
set_option maxHeartbeats 1800000
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem matrix_congruence_rank (P Q M : Matrix ι ι F2) (hQP : Q*P=1) :
    (P*M*Pᵀ).rank=M.rank := by
  have hi : Q*(P*M*Pᵀ)*Qᵀ=M := by
    calc
      _ = (Q*P)*M*(Pᵀ*Qᵀ) := by simp only [Matrix.mul_assoc]
      _ = M := by rw [hQP,← Matrix.transpose_mul,hQP,Matrix.transpose_one,Matrix.one_mul,Matrix.mul_one]
  apply le_antisymm
  · exact (Matrix.rank_mul_le_left (P*M) Pᵀ).trans (Matrix.rank_mul_le_right P M)
  · calc
      M.rank=(Q*(P*M*Pᵀ)*Qᵀ).rank := congrArg Matrix.rank hi.symm
      _ ≤ (P*M*Pᵀ).rank :=
        (Matrix.rank_mul_le_left (Q*(P*M*Pᵀ)) Qᵀ).trans
          (Matrix.rank_mul_le_right Q (P*M*Pᵀ))

theorem map_isSymm {τ : Tensor3 ι ι ι} (hS : τ.IsSymm) (P : Matrix ι ι F2) :
    (τ.map P P P).IsSymm := by
  intro i j k
  constructor
  · rw [Tensor3.map_apply_form,Tensor3.map_apply_form]
    exact hS.form_swap12 _ _ _
  · rw [Tensor3.map_apply_form,Tensor3.map_apply_form]
    exact hS.form_swap23 _ _ _

theorem map_alternating {τ : Tensor3 ι ι ι} (hAlt : ∀ x z,τ.form x x z=0)
    (P : Matrix ι ι F2) : ∀ x z,(τ.map P P P).form x x z=0 := by
  intro x z
  rw [Tensor3.form_map]
  exact hAlt _ _

theorem vecMul_ne_zero (P Q : Matrix ι ι F2) (hPQ : P*Q=1) (x : ι → F2) (hx : x≠0) :
    x ᵥ* P≠0 := by
  intro hz
  have hh := congrArg (fun y => y ᵥ* Q) hz
  rw [Matrix.vecMul_vecMul,hPQ,Matrix.vecMul_one,Matrix.zero_vecMul] at hh
  exact hx hh

theorem map_contract_rank {τ : Tensor3 ι ι ι} (P Q : Matrix ι ι F2) (hQP : Q*P=1)
    (x : ι → F2) : ((τ.map P P P).contract1 x).rank=(τ.contract1 (x ᵥ* P)).rank := by
  rw [Tensor3.contract1_map,matrix_congruence_rank P Q _ hQP]

theorem map_slice_floor {τ : Tensor3 ι ι ι} {d : ℕ}
    (hFloor : ∀ x : ι → F2,x≠0 → d≤(τ.contract1 x).rank)
    (P Q : Matrix ι ι F2) (hPQ : P*Q=1) (hQP : Q*P=1) :
    ∀ x : ι → F2,x≠0 → d≤((τ.map P P P).contract1 x).rank := by
  intro x hx
  rw [map_contract_rank P Q hQP]
  exact hFloor _ (vecMul_ne_zero P Q hPQ x hx)

theorem factor_map_eval (P : Matrix ι ι F2) (a x : ι → F2) :
    (P*ᵥa) ⬝ᵥ x=a ⬝ᵥ (x ᵥ* P) := by
  rw [dotProduct_comm,Matrix.dotProduct_mulVec,dotProduct_comm]

theorem map_weight {r : ℕ} (D : Decomp ι ι ι r) (P : Matrix ι ι F2) (x : ι → F2) :
    (D.map P P P).wt1 x=D.wt1 (x ᵥ* P) := by
  unfold Decomp.wt1
  congr 1
  ext t
  simp only [Decomp.map,factor_map_eval]

theorem map_weight_six_floor {τ : Tensor3 ι ι ι} {r : ℕ}
    (D : Decomp ι ι ι r) (hFloor : ∀ x,D.wt1 x=6 → 6≤(τ.contract1 x).rank)
    (P Q : Matrix ι ι F2) (hQP : Q*P=1) :
    ∀ x,(D.map P P P).wt1 x=6 → 6≤((τ.map P P P).contract1 x).rank := by
  intro x hx
  rw [map_contract_rank P Q hQP]
  exact hFloor _ ((map_weight D P x) ▸ hx)

/-- Simultaneous term permutations preserve selected-code weights. -/
theorem reindex_weight {r : ℕ} (D : Decomp ι ι ι r) (e : Equiv.Perm (Fin r)) (x : ι → F2) :
    (D.reindex e).wt1 x=D.wt1 x := by
  classical
  unfold Decomp.wt1
  apply Finset.card_bij (fun t _ => e t)
  · intro t ht
    exact mem_filter.2 ⟨mem_univ _,(mem_filter.1 ht).2⟩
  · intro a ha b hb hab
    exact e.injective hab
  · intro t ht
    refine ⟨e.symm t,?_,e.apply_symm_apply t⟩
    refine mem_filter.2 ⟨mem_univ _,?_⟩
    change D.a (e (e.symm t)) ⬝ᵥ x=1
    rw [e.apply_symm_apply]
    exact (mem_filter.1 ht).2

end Sl3Rank.CodeNormalization
#print axioms Sl3Rank.CodeNormalization.map_weight_six_floor
