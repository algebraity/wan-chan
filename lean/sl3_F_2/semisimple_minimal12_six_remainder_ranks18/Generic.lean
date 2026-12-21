import Sl3Rank.Tensor

namespace Sl3Rank.Sem12Remainder
open Matrix Finset
set_option maxHeartbeats 2400000

/-- Two linear forms with pointwise zero product on a subspace cannot
both be nonzero there. This generic fact is valid over every field. -/
theorem linear_forms_zero_product_on_subspace
    {K V : Type*} [Field K] [AddCommGroup V] [Module K V]
    (H : Submodule K V) (f g : V →ₗ[K] K)
    (hprod : ∀ z∈H,f z*g z=0) :
    (∀ z∈H,f z=0) ∨ (∀ z∈H,g z=0) := by
  classical
  by_cases hf : ∀ z∈H,f z=0
  · exact Or.inl hf
  · right
    push Not at hf
    obtain ⟨u,hu,hfu⟩ := hf
    have hgu : g u=0 := (mul_eq_zero.1 (hprod u hu)).resolve_left hfu
    intro v hv
    by_contra hgv
    have hfv : f v=0 := (mul_eq_zero.1 (hprod v hv)).resolve_right hgv
    have hsum := hprod (u+v) (H.add_mem hu hv)
    have hz : f u*g v=0 := by simpa only [map_add,hgu,hfv,add_zero,zero_add] using hsum
    exact mul_ne_zero hfu hgv hz

def dotForm {n : Type*} [Fintype n] (a : n → F2) : (n → F2) →ₗ[F2] F2 where
  toFun z := a ⬝ᵥ z
  map_add' u v := dotProduct_add _ _ _
  map_smul' k z := by simp only [dotProduct_smul,RingHom.id_apply]

/-- Every original remainder product vanishes on H x H when its full
opposite columns are independent and the original diagonal identity is zero. -/
theorem original_remainder_columns_dependent
    {n : Type*} [Fintype n] [DecidableEq n] {r : ℕ}
    (D : Decomp n n n r) (J K : Finset (Fin r))
    (H W : Submodule F2 (n → F2)) (hHW : H≤W)
    (hOutside : ∀ t,t∉J → ∀ z∈W,D.b t ⬝ᵥ z=0)
    (hActive : ∀ t∈K,∀ z∈H,D.a t ⬝ᵥ z=0)
    (hAlt : ∀ z∈H,∀ w,D.eval.form z z w=0)
    (hNonzero : ∃ u∈H,∃ v∈H,∃ w,D.eval.form u v w≠0) :
    ¬LinearIndependent F2 (fun t : ↥(SDiff.sdiff J K) => D.c t) := by
  classical
  intro hLI
  let R := J\K
  have hquad (z : n → F2) (hz : z∈H) :
      (∑ t : R,((D.a t ⬝ᵥ z)*(D.b t ⬝ᵥ z)) • D.c t)=0 := by
    funext k
    simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Pi.zero_apply]
    change (∑ t : R,(D.a t ⬝ᵥ z)*(D.b t ⬝ᵥ z)*D.c t k)=0
    rw [show (∑ t : R,(D.a t ⬝ᵥ z)*(D.b t ⬝ᵥ z)*D.c t k)=
      ∑ t∈R,(D.a t ⬝ᵥ z)*(D.b t ⬝ᵥ z)*D.c t k from
      Finset.sum_coe_sort R (fun t => (D.a t ⬝ᵥ z)*(D.b t ⬝ᵥ z)*D.c t k)]
    have hform := hAlt z hz (Pi.single k 1)
    rw [D.form_eval] at hform
    simp only [dotProduct_single,mul_one] at hform
    have he : (∑ t∈R,(D.a t ⬝ᵥ z)*(D.b t ⬝ᵥ z)*D.c t k)=
        ∑ t : Fin r,(D.a t ⬝ᵥ z)*(D.b t ⬝ᵥ z)*D.c t k := by
      apply Finset.sum_subset (Finset.subset_univ R)
      intro t ht hn
      by_cases hj : t∈J
      · have hk : t∈K := by
          by_contra hnk
          exact hn (Finset.mem_sdiff.2 ⟨hj,hnk⟩)
        rw [hActive t hk z hz,zero_mul,zero_mul]
      · rw [hOutside t hj z (hHW hz),mul_zero,zero_mul]
    exact he.trans hform
  have hprod (t : R) (z : n → F2) (hz : z∈H) : (D.a t ⬝ᵥ z)*(D.b t ⬝ᵥ z)=0 :=
    (linearIndependent_iff'.1 hLI) univ (fun s : R => (D.a s ⬝ᵥ z)*(D.b s ⬝ᵥ z))
      (hquad z hz) t (mem_univ _)
  have hslot (t : R) : (∀ z∈H,D.a t ⬝ᵥ z=0) ∨ (∀ z∈H,D.b t ⬝ᵥ z=0) :=
    linear_forms_zero_product_on_subspace H (dotForm (D.a t)) (dotForm (D.b t)) (hprod t)
  obtain ⟨u,hu,v,hv,w,hn⟩ := hNonzero
  apply hn
  rw [D.form_eval]
  apply Finset.sum_eq_zero
  intro t ht
  by_cases hj : t∈J
  · by_cases hk : t∈K
    · rw [hActive t hk u hu,zero_mul,zero_mul]
    · rcases hslot ⟨t,Finset.mem_sdiff.2 ⟨hj,hk⟩⟩ with ha | hb
      · rw [ha u hu,zero_mul,zero_mul]
      · rw [hb v hv,mul_zero,zero_mul]
  · rw [hOutside t hj v (hHW hv),mul_zero,zero_mul]

/-- For six original remainder slots, the same full-column argument
gives the upper rank five without any polynomial or binary enumeration. -/
theorem original_six_remainder_span_le_five
    {n : Type*} [Fintype n] [DecidableEq n] {r : ℕ}
    (D : Decomp n n n r) (J K : Finset (Fin r))
    (hcard : (SDiff.sdiff J K).card=6)
    (H W : Submodule F2 (n → F2)) (hHW : H≤W)
    (hOutside : ∀ t,t∉J → ∀ z∈W,D.b t ⬝ᵥ z=0)
    (hActive : ∀ t∈K,∀ z∈H,D.a t ⬝ᵥ z=0)
    (hAlt : ∀ z∈H,∀ w,D.eval.form z z w=0)
    (hNonzero : ∃ u∈H,∃ v∈H,∃ w,D.eval.form u v w≠0) :
    Module.finrank F2 (Submodule.span F2 (Set.range fun t : ↥(SDiff.sdiff J K) => D.c t))≤5 := by
  classical
  let f : ↥(SDiff.sdiff J K) → n → F2 := fun t => D.c t
  have hcard6 : Fintype.card ↥(SDiff.sdiff J K)=6 := by simpa only [Fintype.card_coe] using hcard
  have hle := finrank_range_le_card (R := F2) f
  rw [hcard6] at hle
  by_contra hn
  change ¬Module.finrank F2 (Submodule.span F2 (Set.range f))≤5 at hn
  have hdim : Module.finrank F2 (Submodule.span F2 (Set.range f))=6 := by
    change Module.finrank F2 (Submodule.span F2 (Set.range f))≤6 at hle
    omega
  have hLI : LinearIndependent F2 f := linearIndependent_iff_card_eq_finrank_span.2 (hcard6.trans hdim.symm)
  exact original_remainder_columns_dependent D J K H W hHW hOutside hActive hAlt hNonzero hLI

end Sl3Rank.Sem12Remainder
#print axioms Sl3Rank.Sem12Remainder.linear_forms_zero_product_on_subspace
#print axioms Sl3Rank.Sem12Remainder.original_remainder_columns_dependent
#print axioms Sl3Rank.Sem12Remainder.original_six_remainder_span_le_five
