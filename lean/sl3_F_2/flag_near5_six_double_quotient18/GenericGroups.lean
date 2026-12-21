import sl3_F_2.flag_near5_six_double_quotient18.NonDistinguished

namespace Sl3Rank.AltThree.DoubleQuotient
open Matrix Finset Bits
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

/-- Five named groups give five independent coefficient relations, also
when unnamed zero-product slots are present. -/
theorem five_named_quotient_bound {κ : Type*} [Fintype κ] [DecidableEq κ]
    (hκ : Fintype.card κ=5) (a b : ℕ) (u v : Fin 7 → V3)
    (labels : Fin 7 → Option κ) (hf : ∀ g,∃ t,labels t=some g)
    (fixed : κ → V3) (hfixed : ∀ g t,labels t=some g → u t=fixed g)
    (h : V3) (hline : quotient b*ᵥ h=0)
    (hsum : ∀ g,∑ t∈univ.filter (fun t => labels t=some g),v t=h) :
    Module.finrank F2 (Submodule.span F2 (Set.range fun t => doubleMap a b (productVector (u t) (v t))))≤2 := by
  let w : Fin 7 → V4 := fun t => doubleMap a b (productVector (u t) (v t))
  have hz (g : κ) : ∑ t∈univ.filter (fun t => labels t=some g),w t=0 := by
    let L := (leftProduct (quotient a*ᵥ fixed g)).comp (quotient b).mulVecLin
    have he : (∑ t∈univ.filter (fun t => labels t=some g),w t)=
        ∑ t∈univ.filter (fun t => labels t=some g),L (v t) := by
      apply sum_congr rfl
      intro t ht
      change doubleMap a b (productVector (u t) (v t))=productTwo (quotient a*ᵥ fixed g) (quotient b*ᵥ v t)
      rw [doubleMap_product,hfixed g t (mem_filter.1 ht).2]
    rw [he,← map_sum,hsum]
    change productTwo (quotient a*ᵥ fixed g) (quotient b*ᵥ h)=0
    rw [hline]
    funext k
    exact mul_zero _
  have hh := partial_group_span_bound labels hf w hz
  rw [hκ] at hh
  simp only [Fintype.card_fin] at hh
  exact Nat.le_of_add_le_add_right (show Module.finrank F2 (Submodule.span F2 (Set.range w))+5≤2+5 by simpa using hh)

theorem named_groups_force_equal_line {κ : Type*} [Fintype κ] [DecidableEq κ]
    (hκ : Fintype.card κ=5) (a b : Fin 7) (u v : Fin 7 → V3)
    (labels : Fin 7 → Option κ) (hf : ∀ g,∃ t,labels t=some g)
    (fixed : κ → V3) (hfixed : ∀ g t,labels t=some g → u t=fixed g)
    (hsum : ∀ g,∑ t∈univ.filter (fun t => labels t=some g),v t=vec 3 (b.val+1))
    (hAlt : altSpace.map (doubleMap (a.val+1) (b.val+1))≤
      Submodule.span F2 (Set.range fun t => doubleMap (a.val+1) (b.val+1) (productVector (u t) (v t)))) : a=b := by
  have hline : quotient (b.val+1)*ᵥ vec 3 (b.val+1)=0 :=
    (quotient_kernel_checked b ⟨b.val+1,by omega⟩).2 (Or.inr rfl)
  have hu := five_named_quotient_bound hκ (a.val+1) (b.val+1) u v labels hf fixed hfixed _ hline hsum
  by_contra hn
  have hl := (image_alt_lower a b hn).trans (Submodule.finrank_mono hAlt)
  omega

end Sl3Rank.AltThree.DoubleQuotient
#print axioms Sl3Rank.AltThree.DoubleQuotient.named_groups_force_equal_line
