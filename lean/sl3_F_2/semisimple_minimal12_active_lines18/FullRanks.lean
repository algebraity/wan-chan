import sl3_F_2.semisimple_minimal12_active_lines18.ActualCore

namespace Sl3Rank.Sl3.Sem12Active
open Matrix Finset Bits PC Sem12Point5
set_option maxHeartbeats 2600000

theorem actual_original_active_factorization {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) (x : ℕ) :
    tau.contract1 (vec 8 x)=fullActive D D.a x*(fullActive D D.c x)ᵀ := by
  classical
  have hE : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  rw [← hE,D.swap12.contract1_eval_active]
  change (∑ t∈pointActive D x,Matrix.vecMulVec (D.a t) (D.c t))=_
  rw [← Finset.sum_coe_sort]
  exact (colMat_mul_transpose (fun t : pointActive D x => D.a t)
    (fun t : pointActive D x => D.c t)).symm

/-- A positive radical restriction adds a dimension above the actual
rank-four image of a full active factorization. -/
theorem active_full_rank_ge_five_of_restriction_positive {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (f g : Fin r → V) (x : ℕ)
    (hM : tau.contract1 (vec 8 x)=fullActive D f x*(fullActive D g x)ᵀ)
    (hd : (tau.contract1 (vec 8 x)).rank=4)
    (hp : 1≤(restrictedActive D f x).rank) : 5≤(fullActive D f x).rank := by
  classical
  by_contra hn
  have hb : (colMat (fun t : pointActive D x => f t)).rank≤(tau.contract1 (vec 8 x)).rank := by
    change (fullActive D f x).rank≤_
    rw [hd]
    omega
  have hzero : restrictedActive D f x=0 := by
    ext i t
    change Tensor3.basisRows (radical tau (vec 8 x)) i ⬝ᵥ f t=0
    rw [dotProduct_comm]
    exact col_vanish_of_rank_eq (fun t : pointActive D x => f t)
      (fun t : pointActive D x => g t) (tau.contract1 (vec 8 x)) hM
      (tau_isSymm.contract1_symm _) hb _
      (mem_radical.1 (Module.finBasis F2 (radical tau (vec 8 x)) i).property) t
  rw [hzero,Matrix.rank_zero] at hp
  omega

/-- At original selected point weight six, both full active opposite
matrices have rank five; no full-rank or quotient-rank premise is imposed. -/
theorem actual_sem_point6_active_both_full_rank_five {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    (fullActive D D.a x).rank=5 ∧ (fullActive D D.c x).rank=5 := by
  classical
  have hrank := actual_sem_slice_rank_four x hx hs
  have hR := actual_sem_point6_active_both_rank_one hr D hD x hx hs hl hk
  have hM := actual_original_active_factorization D hD x
  have hM' : tau.contract1 (vec 8 x)=fullActive D D.c x*(fullActive D D.a x)ᵀ := by
    rw [← tau_isSymm.contract1_symm (vec 8 x),hM,Matrix.transpose_mul,Matrix.transpose_transpose]
  have ha := active_full_rank_ge_five_of_restriction_positive D D.a D.c x hM hrank (by omega)
  have hc := active_full_rank_ge_five_of_restriction_positive D D.c D.a x hM' hrank (by omega)
  have hsyl := sylvester (fullActive D D.a x) (fullActive D D.c x)ᵀ
  rw [Matrix.rank_transpose,← hM,hrank] at hsyl
  have hcard : Fintype.card (pointActive D x)=6 := by
    rw [Fintype.card_coe]
    exact hk
  rw [hcard] at hsyl
  omega

end Sl3Rank.Sl3.Sem12Active
#print axioms Sl3Rank.Sl3.Sem12Active.actual_original_active_factorization
#print axioms Sl3Rank.Sl3.Sem12Active.active_full_rank_ge_five_of_restriction_positive
#print axioms Sl3Rank.Sl3.Sem12Active.actual_sem_point6_active_both_full_rank_five
