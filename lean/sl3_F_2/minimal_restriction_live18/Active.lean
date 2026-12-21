import sl3_F_2.minimal_restriction_live18.Rows

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 1600000
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- If a radical restriction is represented by its lower-bound number of
live terms, every live opposite term is inactive at the first input. -/
theorem minimal_live_active_vanish {τ : Tensor3 ι ι ι} (hS : τ.IsSymm) {r ρ : ℕ}
    (D : Decomp ι ι ι r) (hD : D.eval=τ) (x : ι → F2)
    (W : Submodule F2 (ι → F2)) (hW : W≤radical τ x)
    (hρ : ρ≤τ.rrank W ⊤ ⊤) (hlive : subspaceLive D.b W=ρ) :
    ∀ t,D.a t ⬝ᵥ x=1 → ∀ w∈W,D.b t ⬝ᵥ w=0 := by
  classical
  let Q := Tensor3.basisRows W
  let E := D.map (1 : Matrix ι ι F2) Q (1 : Matrix ι ι F2)
  let U := univ.filter fun t => ¬∀ w∈W,D.b t ⬝ᵥ w=0
  let S := U.filter fun t => D.a t ⬝ᵥ x=1
  have hcard : U.card=ρ := hlive
  have hSU : S⊆U := filter_subset _ _
  have ha : ∀ t,E.a t=D.a t := fun _ => Matrix.one_mulVec _
  have hc : ∀ t,E.c t=D.c t := fun _ => Matrix.one_mulVec _
  have hb : ∀ t,t∉U → E.b t=0 := by
    intro t ht
    exact (basisRows_mulVec_zero_iff W _).2 (by
      simpa only [U,mem_filter,mem_univ,true_and,not_not] using ht)
  have hE : E.eval=τ.map (1 : Matrix ι ι F2) Q (1 : Matrix ι ι F2) := by
    rw [Decomp.eval_map,hD]
  have hRank : ρ≤E.eval.rank := by
    rw [hE,rrank_snd_eq,hS.rrank_eq_12];exact hρ
  have hzero : E.eval.contract1 x=0 := by
    rw [hE,Tensor3.contract1_map,Matrix.vecMul_one,Matrix.transpose_one,Matrix.mul_one]
    exact (basisRows_radical hS x W hW).1
  have hrel0 : ∀ j k,∑ t,(D.a t ⬝ᵥ x)*(E.b t j*E.c t k)=0 := by
    intro j k
    have hh := congrArg (fun M => M j k) (E.contract1_eval x)
    simp only [Matrix.sum_apply,Matrix.smul_apply,Matrix.vecMulVec_apply,smul_eq_mul,ha] at hh
    rw [← hh,hzero]
    rfl
  have hrel : ∀ j k,∑ t∈S,E.b t j*E.c t k=0 := by
    intro j k
    rw [← hrel0 j k,show S=univ.filter (fun t => t∈U ∧ D.a t ⬝ᵥ x=1) by
      ext t;simp [S],sum_filter]
    apply sum_congr rfl
    intro t _
    by_cases ht : t∈U
    · rcases F2.eq_zero_or_eq_one (D.a t ⬝ᵥ x) with h0 | h1
      · simp [ht,h0]
      · simp [ht,h1]
    · simp [ht,hb t ht]
  have hTU : (fun j k i => ∑ t∈U,E.b t j*E.c t k*E.a t i)=E.swap12.swap23.eval := by
    funext j k i
    change (∑ t∈U,E.b t j*E.c t k*E.a t i)=∑ t,E.b t j*E.c t k*E.a t i
    exact sum_subset (subset_univ _) (fun t _ ht => by rw [hb t ht];simp)
  have hRankRot : ρ≤E.swap12.swap23.eval.rank := by
    rw [Decomp.eval_swap23,Decomp.eval_swap12,Tensor3.rank_swap23,Tensor3.rank_swap12]
    exact hRank
  intro t ht
  by_contra hv
  have hU : t∈U := mem_filter.2 ⟨mem_univ _,hv⟩
  have hSt : t∈S := mem_filter.2 ⟨hU,ht⟩
  have hAbs := Tensor3.hasRankLE_absorb U S E.b E.c E.a hSU t hSt hrel
  rw [hTU] at hAbs
  have hbound := Tensor3.rank_le_of_hasRankLE hAbs
  have hpos : 0<U.card := card_pos.2 ⟨t,hU⟩
  omega

/-- Any first weight larger than the number of slots outside a minimal
radical restriction forces one extra opposite live term. -/
theorem active_weight_strict_live_b {τ : Tensor3 ι ι ι} (hS : τ.IsSymm) {r ρ : ℕ}
    (D : Decomp ι ι ι r) (hD : D.eval=τ) (x : ι → F2)
    (W : Submodule F2 (ι → F2)) (hW : W≤radical τ x)
    (hρ : ρ≤τ.rrank W ⊤ ⊤) (hw : r<ρ+D.wt1 x) :
    ρ+1≤subspaceLive D.b W := by
  classical
  have hf := subspaceLive_ge hS D hD W hρ
  by_contra hn
  have he : subspaceLive D.b W=ρ := by omega
  have hv := minimal_live_active_vanish hS D hD x W hW hρ he
  let I := univ.filter fun t => D.a t ⬝ᵥ x=1
  let U := univ.filter fun t => ¬∀ w∈W,D.b t ⬝ᵥ w=0
  have hI : I.card=D.wt1 x := rfl
  have hU : U.card=ρ := he
  have hdis : Disjoint I U := by
    rw [disjoint_left]
    intro t hi hu
    exact (mem_filter.1 hu).2 (hv t (mem_filter.1 hi).2)
  have hbnd : (I∪U).card≤r := by simpa using card_le_univ (I∪U)
  rw [card_union_of_disjoint hdis,hI,hU] at hbnd
  omega

theorem active_weight_strict_live {τ : Tensor3 ι ι ι} (hS : τ.IsSymm) {r ρ : ℕ}
    (D : Decomp ι ι ι r) (hD : D.eval=τ) (x : ι → F2)
    (W : Submodule F2 (ι → F2)) (hW : W≤radical τ x)
    (hρ : ρ≤τ.rrank W ⊤ ⊤) (hw : r<ρ+D.wt1 x) :
    ρ+1≤subspaceLive D.b W ∧ ρ+1≤subspaceLive D.c W := by
  have hD23 : D.swap23.eval=τ := by rw [Decomp.eval_swap23,hD,hS.swap23_eq]
  exact ⟨active_weight_strict_live_b hS D hD x W hW hρ hw,
    active_weight_strict_live_b hS D.swap23 hD23 x W hW hρ hw⟩

end Sl3Rank
#print axioms Sl3Rank.active_weight_strict_live
