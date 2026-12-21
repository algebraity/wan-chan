import sl3_F_2.minimal_restriction_live18.RankOne

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 1400000

theorem matrix_dual_column_exists {n t : Type*} [Fintype n] [Fintype t]
    [DecidableEq t] (B : Matrix n t F2) (hB : B.rank=Fintype.card t) (s : t) :
    ∃ z : n → F2,Bᵀ*ᵥz=Pi.single s 1 := by
  classical
  have htop : LinearMap.range Bᵀ.mulVecLin=⊤ := by
    apply Submodule.eq_top_of_finrank_eq
    change Bᵀ.rank=Module.finrank F2 (t → F2)
    rw [Matrix.rank_transpose,hB]
    simp
  exact (LinearMap.range_eq_top.1 htop) (Pi.single s 1)

theorem matrix_full_column_nonzero {n t : Type*} [Fintype n] [Fintype t]
    (B : Matrix n t F2) (hB : B.rank=Fintype.card t) (s : t) :
    (fun i => B i s)≠0 := by
  classical
  obtain ⟨z,hz⟩ := matrix_dual_column_exists B hB s
  have hh := congrFun hz s
  have hv : (fun i => B i s) ⬝ᵥ z=1 := by
    simpa [Matrix.mulVec,Matrix.transpose_apply,Pi.single_apply] using hh
  intro hzero
  rw [hzero,zero_dotProduct] at hv
  exact zero_ne_one hv

/-- Full column rank and an alternating matrix product forbid equality
of a paired column. No distinctness assumption is made on the original
tensor factors. -/
theorem full_rank_alternating_product_pair {n t : Type*} [Fintype n] [Fintype t]
    (B C : Matrix n t F2) (hB : B.rank=Fintype.card t) (hC : C.rank=Fintype.card t)
    (halt : ∀ z : n → F2,z ⬝ᵥ ((B*Cᵀ)*ᵥz)=0) (s : t) :
    (fun i => B i s)≠0 ∧ (fun i => C i s)≠0 ∧ (fun i => B i s)≠(fun i => C i s) := by
  classical
  refine ⟨matrix_full_column_nonzero B hB s,matrix_full_column_nonzero C hC s,?_⟩
  intro heq
  obtain ⟨z,hz⟩ := matrix_dual_column_exists B hB s
  have hBz : (fun i => B i s) ⬝ᵥ z=1 := by
    have hh := congrFun hz s
    simpa [Matrix.mulVec,Matrix.transpose_apply,Pi.single_apply] using hh
  have hCz : (Cᵀ*ᵥz) s=1 := by
    change (fun i => C i s) ⬝ᵥ z=1
    rw [← heq];exact hBz
  have hdot : z ⬝ᵥ ((B*Cᵀ)*ᵥz)=(Bᵀ*ᵥz) ⬝ᵥ (Cᵀ*ᵥz) := by
    rw [← Matrix.mulVec_mulVec,Matrix.dotProduct_mulVec]
    simp only [Matrix.mulVec_transpose]
  rw [halt,hz,single_dotProduct,hCz] at hdot
  simpa using hdot

/-- In a tight alternating slice, every active opposite pair consists of
two nonzero unequal covectors. Over F2 that is an independent pair. -/
theorem Decomp.tight_active_pair {ι : Type*} [Fintype ι] [DecidableEq ι]
    {τ : Tensor3 ι ι ι} (hS : τ.IsSymm) (halt : ∀ x z,τ.form x x z=0) {r : ℕ}
    (D : Decomp ι ι ι r) (hD : D.eval=τ) (x : ι → F2)
    (htight : D.wt1 x≤(τ.contract1 x).rank) (t : Fin r) (ht : D.a t ⬝ᵥ x=1) :
    D.b t≠0 ∧ D.c t≠0 ∧ D.b t≠D.c t := by
  classical
  let I := univ.filter fun s => D.a s ⬝ᵥ x=1
  let B := columnMatrix I D.b
  let C := columnMatrix I D.c
  have hM : B*Cᵀ=τ.contract1 x := by
    rw [columnMatrix_mul_transpose,← D.contract1_eval_active,hD]
  have hCard : Fintype.card I=D.wt1 x := by rw [Fintype.card_coe];rfl
  have hB : B.rank=Fintype.card I := by
    have hf : (τ.contract1 x).rank≤B.rank := hM ▸ Matrix.rank_mul_le_left B Cᵀ
    have hb := Matrix.rank_le_card_width B
    omega
  have hC : C.rank=Fintype.card I := by
    have hf : (τ.contract1 x).rank≤C.rank := by
      have hh := Matrix.rank_mul_le_right B Cᵀ
      rwa [hM,Matrix.rank_transpose] at hh
    have hc := Matrix.rank_le_card_width C
    omega
  have ha : ∀ z : ι → F2,z ⬝ᵥ ((B*Cᵀ)*ᵥz)=0 := by
    intro z
    rw [hM]
    change τ.form x z z=0
    rw [hS.form_swap12,hS.form_swap23]
    exact halt z x
  exact full_rank_alternating_product_pair B C hB hC ha (⟨t,mem_filter.2 ⟨mem_univ _,ht⟩⟩ : I)

end Sl3Rank
#print axioms Sl3Rank.Decomp.tight_active_pair
