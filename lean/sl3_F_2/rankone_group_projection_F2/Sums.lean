import sl3_F_2.rankone_group_projection_F2.Groups

namespace Sl3Rank.AltThree.GroupProjection
open Matrix Finset
set_option maxHeartbeats 2000000

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ]

def groupSums (f : ι → κ) (v : ι → V3) : κ → V3 :=
  fun g => ∑ t ∈ univ.filter (fun t => f t=g),v t

theorem grouped_columns_mul_sums_eq_zero (f : ι → κ) (w : κ → V9) (v : ι → V3)
    (hz : ∀ i j,∑ t : ι,w (f t) i*v t j=0) :
    columns w * (columns (groupSums f v))ᵀ=0 := by
  classical
  ext i j
  change (∑ g : κ,w g i*(∑ t ∈ univ.filter (fun t => f t=g),v t) j)=0
  simp only [Finset.sum_apply,Finset.mul_sum]
  have he : (∑ g : κ,∑ t ∈ univ.filter (fun t => f t=g),w g i*v t j)=
      ∑ g : κ,∑ t ∈ univ.filter (fun t => f t=g),w (f t) i*v t j := by
    apply sum_congr rfl
    intro g _
    apply sum_congr rfl
    intro t ht
    rw [(mem_filter.1 ht).2]
  rw [he,sum_fiberwise]
  exact hz i j

/-- The span of opposite group sums has dimension at most the number of
groups minus the rank of the distinct pair columns. -/
theorem groupSums_dimension (f : ι → κ) (w : κ → V9) (v : ι → V3)
    (hz : ∀ i j,∑ t : ι,w (f t) i*v t j=0) :
    Module.finrank F2 (Submodule.span F2 (Set.range w))+
      Module.finrank F2 (Submodule.span F2 (Set.range (groupSums f v)))≤Fintype.card κ := by
  have hh := Matrix.rank_add_rank_le_card_of_mul_eq_zero (grouped_columns_mul_sums_eq_zero f w v hz)
  rwa [Matrix.rank_transpose,columns_rank,columns_rank] at hh

/-- Passing from slot columns to their surjective group list preserves span. -/
theorem grouped_span (f : ι → κ) (hf : Function.Surjective f) (w : κ → V9) :
    Submodule.span F2 (Set.range fun t => w (f t))=Submodule.span F2 (Set.range w) := by
  congr 1
  ext z
  constructor
  · rintro ⟨t,rfl⟩
    exact ⟨f t,rfl⟩
  · rintro ⟨g,rfl⟩
    obtain ⟨t,ht⟩ := hf g
    exact ⟨t,congrArg w ht⟩

theorem slot_pair_rank_bound {r : ℕ} (w : Fin r → V9) (v : Fin r → V3)
    (hv : Module.finrank F2 (Submodule.span F2 (Set.range v))=3)
    (hz : ∀ i j,∑ t : Fin r,w t i*v t j=0) :
    Module.finrank F2 (Submodule.span F2 (Set.range w))+3≤r := by
  have hmul : columns w * (columns v)ᵀ=0 := by
    ext i j
    exact hz i j
  have hh := Matrix.rank_add_rank_le_card_of_mul_eq_zero hmul
  rwa [Matrix.rank_transpose,columns_rank,columns_rank,hv,Fintype.card_fin] at hh

end Sl3Rank.AltThree.GroupProjection
#print axioms Sl3Rank.AltThree.GroupProjection.groupSums_dimension
#print axioms Sl3Rank.AltThree.GroupProjection.slot_pair_rank_bound
