import sl3_F_2.flag_near5_commuting_strict_live16_18.Main

namespace Sl3Rank.Sl3.FlagMinimalPair
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

theorem active_eq_add_weight_zero {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r)
    (x y : V8) (he : activeSlots D.a x=activeSlots D.a y) : D.wt1 (x+y)=0 := by
  classical
  have hv (t : Fin r) : D.a t ⬝ᵥ (x+y)=0 := by
    have hh : D.a t ⬝ᵥ x=1 ↔ D.a t ⬝ᵥ y=1 := by
      have hmem : t∈activeSlots D.a x ↔ t∈activeSlots D.a y := by rw [he]
      simpa only [activeSlots,mem_filter,mem_univ,true_and] using hmem
    rw [dotProduct_add]
    rcases F2.eq_zero_or_eq_one (D.a t ⬝ᵥ x) with hx | hx
    · have hy : D.a t ⬝ᵥ y=0 := by
        rcases F2.eq_zero_or_eq_one (D.a t ⬝ᵥ y) with hy | hy
        · exact hy
        · exact False.elim (zero_ne_one (hx.symm.trans (hh.mpr hy)))
      rw [hx,hy,add_zero]
    · rw [hx,hh.mp hx]
      decide
  simp [Decomp.wt1,hv]

/-- Two actual commuting triggers have disjoint selected five-slot supports.
Equal supports would annihilate the nonzero sum input. -/
theorem two_trigger_supports_disjoint (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x y : ℕ) (hx : x∈flagsL) (hy : y∈flagsL) (hxy : x≠y)
    (hyW : vec 8 y∈radical tau (vec 8 x))
    (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5) (hay : D.wt1 (vec 8 y)=5) :
    Disjoint (activeSlots D.a (vec 8 x)) (activeSlots D.a (vec 8 y)) := by
  classical
  obtain ⟨p,hp,hpx⟩ := FlagTen.geometries_cover x hx
  have hpg := p.good_of_ready (List.all_eq_true.1 FlagTen.geometries_ready p hp)
  have hRmem : ∀ i,p.R i∈radical tau (vec 8 x) := by
    intro i
    rw [← hpx]
    exact p.rows_mem hpg i
  obtain ⟨u,hu⟩ := FlagTen.frame_common_first D hD x hx ha hc p.R (p.R_rank hpg) hRmem (vec 8 y) hyW
  rcases F2.eq_zero_or_eq_one u with h0 | h1
  · apply disjoint_left.2
    intro t htx hty
    exact zero_ne_one (((hu t htx).trans h0).symm.trans (mem_filter.1 hty).2)
  · have hsub : activeSlots D.a (vec 8 x)⊆activeSlots D.a (vec 8 y) := by
      intro t ht
      exact mem_filter.2 ⟨mem_univ _,(hu t ht).trans h1⟩
    have he : activeSlots D.a (vec 8 x)=activeSlots D.a (vec 8 y) :=
      eq_of_subset_of_card_le hsub (by change D.wt1 (vec 8 y)≤D.wt1 (vec 8 x);omega)
    have hz := active_eq_add_weight_zero D _ _ he
    have hne : vec 8 x+vec 8 y≠0 := by
      intro h
      have hh := congrArg (fun v : V8 => v+vec 8 y) h
      have hyhy : vec 8 y+vec 8 y=0 := by funext i;exact CharTwo.add_self_eq_zero _
      have heq : vec 8 x=vec 8 y := by simpa only [add_assoc,hyhy,add_zero,zero_add] using hh
      exact hxy (vec_injective_lt (by have := flag_input_bounds x hx;norm_num;omega)
        (by have := flag_input_bounds y hy;norm_num;omega) heq)
    have hrank := rank_contract_ge_four (vec 8 x+vec 8 y) hne
    have hwt := D.rank_contract1_le_wt1 (vec 8 x+vec 8 y)
    rw [hD,hz] at hwt
    omega

end Sl3Rank.Sl3.FlagMinimalPair
#print axioms Sl3Rank.Sl3.FlagMinimalPair.two_trigger_supports_disjoint
