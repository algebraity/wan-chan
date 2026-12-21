import sl3_F_2.rankone_group_projection_F2.Incidence

namespace Sl3Rank.AltThree.GroupProjection
open Matrix Finset
set_option maxHeartbeats 2000000

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ]

def columns {n : ℕ} (w : ι → Fin n → F2) : Matrix (Fin n) ι F2 := fun i t => w t i

theorem columns_rank {n : ℕ} (w : ι → Fin n → F2) :
    (columns w).rank=Module.finrank F2 (Submodule.span F2 (Set.range w)) := by
  rw [Matrix.rank_eq_finrank_span_cols]
  rfl

/-- Each disjoint group sum is an explicit relation among the columns. -/
theorem columns_mul_incidence_eq_zero {n : ℕ} (f : ι → κ) (w : ι → Fin n → F2)
    (hw : ∀ g,∑ t ∈ univ.filter (fun t => f t=g),w t=0) :
    columns w * (incidence f)ᵀ=0 := by
  classical
  ext i g
  change (∑ t : ι,w t i*(if f t=g then (1:F2) else 0))=0
  simp only [mul_ite,mul_one,mul_zero]
  rw [← sum_filter]
  have hh := congrFun (hw g) i
  simpa only [Finset.sum_apply,Pi.zero_apply] using hh

theorem column_span_bound {n : ℕ} (f : ι → κ) (hf : Function.Surjective f)
    (w : ι → Fin n → F2) (hw : ∀ g,∑ t ∈ univ.filter (fun t => f t=g),w t=0) :
    Module.finrank F2 (Submodule.span F2 (Set.range w))+Fintype.card κ≤Fintype.card ι := by
  have hh := rank_le_of_group_sums_zero f hf (columns w) (columns_mul_incidence_eq_zero f w hw)
  rwa [columns_rank] at hh

/-- A fixed first factor and a zero sum of the second factors give the
required zero product sum in each group. -/
theorem product_group_sum_zero (f : ι → κ) (a : κ → V3) (b : ι → V3)
    (hb : ∀ g,∑ t ∈ univ.filter (fun t => f t=g),b t=0) (g : κ) :
    ∑ t ∈ univ.filter (fun t => f t=g),productVector (a (f t)) (b t)=0 := by
  classical
  funext i
  simp only [Finset.sum_apply,productVector,Pi.zero_apply]
  have he : (∑ t ∈ univ.filter (fun t => f t=g),
      a (f t) (Fin.ofNat 3 (i.val/3))*b t (Fin.ofNat 3 (i.val%3)))=
      ∑ t ∈ univ.filter (fun t => f t=g),
      a g (Fin.ofNat 3 (i.val/3))*b t (Fin.ofNat 3 (i.val%3)) := by
    apply sum_congr rfl
    intro t ht
    rw [(mem_filter.1 ht).2]
  rw [he,← Finset.mul_sum]
  have hh := congrFun (hb g) (Fin.ofNat 3 (i.val%3))
  simp only [Finset.sum_apply,Pi.zero_apply] at hh
  rw [hh,mul_zero]

theorem product_span_bound (f : ι → κ) (hf : Function.Surjective f)
    (a : κ → V3) (b : ι → V3) (hb : ∀ g,∑ t ∈ univ.filter (fun t => f t=g),b t=0) :
    Module.finrank F2 (Submodule.span F2 (Set.range fun t => productVector (a (f t)) (b t)))+
      Fintype.card κ≤Fintype.card ι :=
  column_span_bound f hf _ (product_group_sum_zero f a b hb)

end Sl3Rank.AltThree.GroupProjection
#print axioms Sl3Rank.AltThree.GroupProjection.product_span_bound
