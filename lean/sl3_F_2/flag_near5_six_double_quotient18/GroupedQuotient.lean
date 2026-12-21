import sl3_F_2.flag_near5_six_double_quotient18.DoubleMaps

namespace Sl3Rank.AltThree.DoubleQuotient
open Matrix Finset Bits
set_option maxHeartbeats 2600000
set_option maxRecDepth 100000

def leftProduct (u : V2) : V2 →ₗ[F2] V4 where
  toFun v := productTwo u v
  map_add' v w := by funext k;simp [productTwo,mul_add]
  map_smul' c v := by funext k;simp [productTwo,smul_eq_mul,mul_left_comm]

/-- Five mandatory groups of seven slots have at most two quotient-span
dimensions. Slots outside these groups are retained without restriction. -/
theorem grouped_quotient_bound (a b : ℕ) (u v : Fin 7 → V3)
    (labels : Fin 7 → Option (Fin 5)) (hf : ∀ g,∃ t,labels t=some g)
    (fixed : Fin 5 → V3) (hfixed : ∀ g,∀ t,labels t=some g → u t=fixed g)
    (h : V3) (hline : quotient b*ᵥ h=0)
    (hsum : ∀ g,∑ t∈univ.filter (fun t => labels t=some g),v t=h) :
    Module.finrank F2 (Submodule.span F2 (Set.range fun t => doubleMap a b (productVector (u t) (v t))))≤2 := by
  let w : Fin 7 → V4 := fun t => doubleMap a b (productVector (u t) (v t))
  have hz (g : Fin 5) : ∑ t∈univ.filter (fun t => labels t=some g),w t=0 := by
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
  simp only [Fintype.card_fin] at hh
  exact Nat.le_of_add_le_add_right (show Module.finrank F2 (Submodule.span F2 (Set.range w))+5≤2+5 by simpa using hh)

/-- The actual Alt3 image has dimension three for distinct quotient lines,
so the five-group quotient bound forces the two lines equal. -/
theorem five_groups_force_equal_line (a b : Fin 7) (u v : Fin 7 → V3)
    (labels : Fin 7 → Option (Fin 5)) (hf : ∀ g,∃ t,labels t=some g)
    (fixed : Fin 5 → V3) (hfixed : ∀ g,∀ t,labels t=some g → u t=fixed g)
    (hsum : ∀ g,∑ t∈univ.filter (fun t => labels t=some g),v t=vec 3 (b.val+1))
    (hAlt : altSpace.map (doubleMap (a.val+1) (b.val+1))≤
      Submodule.span F2 (Set.range fun t => doubleMap (a.val+1) (b.val+1) (productVector (u t) (v t)))) : a=b := by
  have hline : quotient (b.val+1)*ᵥ vec 3 (b.val+1)=0 :=
    (quotient_kernel_checked b ⟨b.val+1,by omega⟩).2 (Or.inr rfl)
  have hupper := grouped_quotient_bound (a.val+1) (b.val+1) u v labels hf fixed hfixed _ hline hsum
  by_contra hn
  have hlower := (image_alt_lower a b hn).trans (Submodule.finrank_mono hAlt)
  omega

end Sl3Rank.AltThree.DoubleQuotient
#print axioms Sl3Rank.AltThree.DoubleQuotient.five_groups_force_equal_line
