import Sl3Rank.Complement

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 1500000

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Ordinary live count on a subspace, including arbitrary zero and repeated
factor vectors. -/
noncomputable def subspaceLive {r : ℕ} (f : Fin r → ι → F2)
    (W : Submodule F2 (ι → F2)) : ℕ := by
  classical
  exact (univ.filter fun t => ¬∀ w∈W,f t ⬝ᵥ w=0).card

theorem subspaceLive_ge {τ : Tensor3 ι ι ι} (hS : τ.IsSymm) {r ρ : ℕ}
    (D : Decomp ι ι ι r) (hD : D.eval=τ) (W : Submodule F2 (ι → F2))
    (hρ : ρ≤τ.rrank W ⊤ ⊤) : ρ≤subspaceLive D.b W := by
  classical
  let U := univ.filter fun t => ¬∀ w∈W,D.b t ⬝ᵥ w=0
  have hh := Tensor3.rrank_le_card_of_vanish2 D ⊤ W ⊤ U (by
    intro t ht
    simpa only [U,mem_filter,mem_univ,true_and,not_not] using ht)
  rw [hD,hS.rrank_eq_12] at hh
  exact hρ.trans hh

/-- If the restricted tensor has rank at least rho, a tight first-family
slice forces strictly more than rho opposite live factors whenever
r<rho+2d. The proof absorbs a dependent pair product in the restricted
decomposition; original minimality is unnecessary. -/
theorem strict_tight_live_b {τ : Tensor3 ι ι ι} (hS : τ.IsSymm) {r ρ d : ℕ}
    (D : Decomp ι ι ι r) (hD : D.eval=τ) (x : ι → F2)
    (W : Submodule F2 (ι → F2)) (hW : W≤radical τ x) (hx : x∈W)
    (hρ : ρ≤τ.rrank W ⊤ ⊤) (hd : d≤(τ.contract1 x).rank)
    (hw : D.wt1 x=d) (hr : r<ρ+2*d) : ρ+1≤subspaceLive D.b W := by
  classical
  have hvan : ∀ t,D.a t ⬝ᵥ x=1 → ∀ w∈W,D.b t ⬝ᵥ w=0 ∧ D.c t ⬝ᵥ w=0 := by
    intro t ht w hwm
    exact D.tight_slice x (hD ▸ hS.contract1_symm x) (by rw [hD,hw];exact hd) t ht w
      (hD ▸ mem_radical.1 (hW hwm))
  let Q := Tensor3.basisRows W
  let E := D.map (1 : Matrix ι ι F2) Q (1 : Matrix ι ι F2)
  have hE : E.eval=τ.map (1 : Matrix ι ι F2) Q (1 : Matrix ι ι F2) := by
    rw [Decomp.eval_map,hD]
  have ha : ∀ t,E.a t=D.a t := fun _ => Matrix.one_mulVec _
  have hc : ∀ t,E.c t=D.c t := fun _ => Matrix.one_mulVec _
  let U := univ.filter fun t => ¬∀ w∈W,D.b t ⬝ᵥ w=0
  have hU : U.card=subspaceLive D.b W := rfl
  have hb : ∀ t,t∉U → E.b t=0 := by
    intro t ht
    have hv : ∀ w∈W,D.b t ⬝ᵥ w=0 := by
      simpa only [U,mem_filter,mem_univ,true_and,not_not] using ht
    funext p
    change Q p ⬝ᵥ D.b t=0
    rw [dotProduct_comm]
    exact hv _ (Module.finBasis F2 W p).2
  have hTU : E.eval=fun i p k => ∑ t∈U,E.a t i*E.b t p*E.c t k := by
    funext i p k
    unfold Decomp.eval
    rw [← sum_subset (subset_univ U)]
    intro t _ ht
    rw [hb t ht];simp
  have hRank : ρ≤E.eval.rank := by
    rw [hE,rrank_snd_eq,hS.rrank_eq_12];exact hρ
  have hRel : ∀ i p,∑ t,(D.c t ⬝ᵥ x)*(E.a t i*E.b t p)=0 := by
    intro i p
    have h1 := congrArg (fun M => M i p) (E.contract3_eval x)
    simp only [Matrix.sum_apply,Matrix.smul_apply,Matrix.vecMulVec_apply,smul_eq_mul,hc] at h1
    rw [← h1,hE,Tensor3.contract3_apply]
    have h2 : (∑ k,x k*τ.map (1 : Matrix ι ι F2) Q (1 : Matrix ι ι F2) i p k)=
        (τ.map (1 : Matrix ι ι F2) Q (1 : Matrix ι ι F2)).form (Pi.single i 1) (Pi.single p 1) x := by
      rw [Tensor3.form_eq_sum3]
      simp [Pi.single_apply,mul_comm]
    rw [h2,Tensor3.form_map,hS.form_rot,form_eq_dot_contract1]
    simp only [Matrix.vecMul_one]
    have heq : Pi.single p 1 ᵥ* Q=Q p := by
      funext k;simp [Matrix.vecMul,dotProduct,Pi.single_apply]
    have hzero : τ.contract1 x *ᵥ Q p=0 := mem_radical.1 (hW (Module.finBasis F2 W p).2)
    rw [heq,hzero,dotProduct_zero]
  have hf := subspaceLive_ge hS D hD W hρ
  by_contra hn
  have hcard : U.card=ρ := by omega
  let S := U.filter fun t => D.c t ⬝ᵥ x=1
  have hSU : S⊆U := filter_subset _ _
  have hRelS : ∀ i p,∑ t∈S,E.a t i*E.b t p=0 := by
    intro i p
    rw [← hRel i p,show S=univ.filter (fun t => t∈U ∧ D.c t ⬝ᵥ x=1) by
      ext t;simp [S],sum_filter]
    apply sum_congr rfl
    intro t _
    by_cases ht : t∈U
    · rcases F2.eq_zero_or_eq_one (D.c t ⬝ᵥ x) with h0 | h1
      · simp [ht,h0]
      · simp [ht,h1]
    · simp [ht,hb t ht]
  have hCzero : ∀ t∈U,D.c t ⬝ᵥ x=0 := by
    intro t ht
    rcases F2.eq_zero_or_eq_one (D.c t ⬝ᵥ x) with h0 | h1
    · exact h0
    · have hs : t∈S := mem_filter.2 ⟨ht,h1⟩
      have habs := Tensor3.hasRankLE_absorb U S E.a E.b E.c hSU t hs hRelS
      rw [← hTU] at habs
      have hbnd := Tensor3.rank_le_of_hasRankLE habs
      have hp : 0<U.card := card_pos.2 ⟨t,ht⟩
      omega
  let I := univ.filter fun t => D.a t ⬝ᵥ x=1
  let K := univ.filter fun t => D.c t ⬝ᵥ x=1
  have hI : I.card=d := hw
  have hK : K.card=D.wt3 x := rfl
  have hIU : Disjoint I U := by
    rw [disjoint_left]
    intro t hi hu
    exact (mem_filter.1 hu).2 (fun w hwm => (hvan t (mem_filter.1 hi).2 w hwm).1)
  have hIK : Disjoint I K := by
    rw [disjoint_left]
    intro t hi hk
    exact zero_ne_one ((hvan t (mem_filter.1 hi).2 x hx).2.symm.trans (mem_filter.1 hk).2)
  have hUK : Disjoint U K := by
    rw [disjoint_left]
    intro t hu hk
    exact zero_ne_one ((hCzero t hu).symm.trans (mem_filter.1 hk).2)
  have hbound : (I∪U∪K).card≤r := by simpa using card_le_univ (I∪U∪K)
  rw [card_union_of_disjoint (disjoint_union_left.2 ⟨hIK,hUK⟩),card_union_of_disjoint hIU,hI,hcard,hK] at hbound
  have hD312 : D.swap23.swap12.eval=τ := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,hS.swap23_eq,hS.swap12_eq]
  have hfloor : d≤D.wt3 x := hd.trans (hD312 ▸ D.swap23.swap12.rank_contract1_le_wt1 x)
  omega

theorem strict_tight_live {τ : Tensor3 ι ι ι} (hS : τ.IsSymm) {r ρ d : ℕ}
    (D : Decomp ι ι ι r) (hD : D.eval=τ) (x : ι → F2)
    (W : Submodule F2 (ι → F2)) (hW : W≤radical τ x) (hx : x∈W)
    (hρ : ρ≤τ.rrank W ⊤ ⊤) (hd : d≤(τ.contract1 x).rank)
    (hw : D.wt1 x=d) (hr : r<ρ+2*d) :
    ρ+1≤subspaceLive D.b W ∧ ρ+1≤subspaceLive D.c W := by
  have hD23 : D.swap23.eval=τ := by rw [Decomp.eval_swap23,hD,hS.swap23_eq]
  exact ⟨strict_tight_live_b hS D hD x W hW hx hρ hd hw hr,
    strict_tight_live_b hS D.swap23 hD23 x W hW hx hρ hd hw hr⟩

end Sl3Rank
#print axioms Sl3Rank.strict_tight_live
