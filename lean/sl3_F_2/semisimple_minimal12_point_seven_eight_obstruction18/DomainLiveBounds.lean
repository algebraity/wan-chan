import sl3_F_2.minimal_restriction_live18.Active

namespace Sl3Rank.Sem12DomainLiveBounds
open Matrix Finset

/-- Every original selected column that vanishes on W is disjoint from
the full original live set; the other original slots are all retained. -/
theorem selected_dead_live_bound {ι : Type*} [Fintype ι] [DecidableEq ι]
    {r k : ℕ} (f : Fin r → ι → F2) (e : Fin k ↪ Fin r)
    (Z : Finset (Fin k)) (W : Submodule F2 (ι → F2))
    (hZ : ∀ t∈Z,∀ w∈W,f (e t) ⬝ᵥ w=0) :
    subspaceLive f W+Z.card≤r := by
  classical
  let L:=univ.filter fun t=>¬∀ w∈W,f t ⬝ᵥ w=0
  let E:=Z.image e
  have hd : Disjoint L E := by
    rw [disjoint_left]
    intro t ht he
    obtain ⟨u,hu,rfl⟩:=mem_image.1 he
    exact (mem_filter.1 ht).2 (hZ u hu)
  have hc : E.card=Z.card:=card_image_iff.2 (fun _ _ _ _ h=>e.injective h)
  have hb : (L∪E).card≤r := by simpa using card_le_univ (L∪E)
  rw [card_union_of_disjoint hd,hc] at hb
  exact hb

/-- A capacity cut uses a lower bound for the same full original family. -/
theorem impossible_of_many_dead_selected {ι : Type*} [Fintype ι] [DecidableEq ι]
    {r k lower : ℕ} (f : Fin r → ι → F2) (e : Fin k ↪ Fin r)
    (Z : Finset (Fin k)) (W : Submodule F2 (ι → F2))
    (hZ : ∀ t∈Z,∀ w∈W,f (e t) ⬝ᵥ w=0)
    (hlower : lower≤subspaceLive f W) (hroom : r<lower+Z.card) : False := by
  have h:=selected_dead_live_bound f e Z W hZ
  omega

/-- Finite full-domain basis pairings prove annihilation of the unchanged
full factor, including every lift coordinate. -/
theorem pairing_zero_of_mem_full_span
    {K ι b : Type*} [Field K] [Fintype ι]
    (B : b → ι → K) (w v : ι → K)
    (hB : ∀ j,B j ⬝ᵥ w=0)
    (hv : v∈Submodule.span K (Set.range B)) : v ⬝ᵥ w=0 := by
  induction hv using Submodule.span_induction with
  | mem u hu => obtain ⟨j,rfl⟩:=hu;exact hB j
  | zero => simp
  | add u z _ _ hu hz => rw [add_dotProduct,hu,hz,add_zero]
  | smul a u _ hu => rw [smul_dotProduct,hu,smul_zero]

theorem zero_of_mem_zero_full_span
    {K ι b : Type*} [Field K] [Fintype ι]
    (B : b → ι → K) (hB : ∀ j,B j=0) (v : ι → K)
    (hv : v∈Submodule.span K (Set.range B)) : v=0 := by
  have hle : Submodule.span K (Set.range B)≤⊥ := by
    apply Submodule.span_le.2
    rintro u ⟨j,rfl⟩
    rw [hB j]
    exact Submodule.zero_mem _
  exact hle hv

end Sl3Rank.Sem12DomainLiveBounds
#print axioms Sl3Rank.Sem12DomainLiveBounds.selected_dead_live_bound
#print axioms Sl3Rank.Sem12DomainLiveBounds.impossible_of_many_dead_selected
#print axioms Sl3Rank.Sem12DomainLiveBounds.pairing_zero_of_mem_full_span
#print axioms Sl3Rank.Sem12DomainLiveBounds.zero_of_mem_zero_full_span
