import sl3_F_2.flag_minimal_live13_middle_ten18.Inside
import sl3_F_2.flag_minimal_live13_middle_ten18.Geometry

namespace Sl3Rank.Sl3.FlagTen
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 2600000
set_option maxRecDepth 100000

theorem liveBlock_swap13 (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5) :
    liveBlock D.swap12.swap23.swap12 (vec 8 x)=liveBlock D (vec 8 x) := by
  have hs := shared_five_block D hD x hx ha hc
  change univ\activeSlots D.c (vec 8 x)=univ\activeSlots D.a (vec 8 x)
  rw [hs.2.1,hs.1]

theorem selected_active_subset (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5)
    (y : Fin 8 → F2) (hy : y∈radical tau (vec 8 x)) :
    activeSlots D.b y⊆liveBlock D (vec 8 x) := by
  classical
  have hs := shared_five_block D hD x hx ha hc
  intro t ht
  refine mem_sdiff.2 ⟨mem_univ _,?_⟩
  intro hI
  rw [hs.1] at hI
  have hz := (mem_filter.1 hI).2 y hy
  exact zero_ne_one (hz.symm.trans (mem_filter.1 ht).2)

/-- Both opposite families have at least seven y-active slots inside J. -/
theorem opposite_inside_floors (p : Geom) (hp : p.good)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 p.x)=5) (hc : D.wt3 (vec 8 p.x)=5) (hk : 8≤D.wt2 (vec 8 p.x)) :
    7≤(inside D.a (liveBlock D (vec 8 p.x)) (vec 8 p.y)).card ∧
    7≤(inside D.c (liveBlock D (vec 8 p.x)) (vec 8 p.y)).card := by
  have hay := strict_regular_first D hD p.x hp.1 ha hc p.R (p.R_rank hp) (p.rows_mem hp)
    hk (vec 8 p.y) (p.y_mem hp) (p.x_mem_y hp) (p.y_rank hp)
  have haz := strict_regular_first D hD p.x hp.1 ha hc p.R (p.R_rank hp) (p.rows_mem hp)
    hk (vec 8 p.z) (p.z_mem hp) (p.x_mem_z hp) (p.z_rank hp)
  have haJ := inside_first_ge_seven D hD p.x hp.1 ha hc p.R (p.R_rank hp) (p.rows_mem hp)
    (vec 8 p.y) (p.y_mem hp) hay (by rw [p.add_eq hp];exact haz)
  let E := D.swap12.swap23.swap12
  have hE : E.eval=tau := by
    simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  have hcy := strict_regular_first E hE p.x hp.1 hc ha p.R (p.R_rank hp) (p.rows_mem hp)
    hk (vec 8 p.y) (p.y_mem hp) (p.x_mem_y hp) (p.y_rank hp)
  have hcz := strict_regular_first E hE p.x hp.1 hc ha p.R (p.R_rank hp) (p.rows_mem hp)
    hk (vec 8 p.z) (p.z_mem hp) (p.x_mem_z hp) (p.z_rank hp)
  have hcJ := inside_first_ge_seven E hE p.x hp.1 hc ha p.R (p.R_rank hp) (p.rows_mem hp)
    (vec 8 p.y) (p.y_mem hp) hcy (by rw [p.add_eq hp];exact hcz)
  change 7≤(inside D.c (liveBlock D.swap12.swap23.swap12 (vec 8 p.x)) (vec 8 p.y)).card at hcJ
  rw [liveBlock_swap13 D hD p.x hp.1 ha hc] at hcJ
  exact ⟨haJ,hcJ⟩

/-- A selected near-seven regular slice contradicts either opposite inside
count, using the existing near-tight matrix alternative only. -/
theorem selected_not_seven (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5)
    (y : Fin 8 → F2) (hy : y∈radical tau (vec 8 x)) (hy6 : (tau.contract1 y).rank=6)
    (hA : 7≤(inside D.a (liveBlock D (vec 8 x)) y).card)
    (hC : 7≤(inside D.c (liveBlock D (vec 8 x)) y).card) : D.wt2 y≠7 := by
  classical
  intro hseven
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  let S := activeSlots D.b y
  let J := liveBlock D (vec 8 x)
  have hSJ : S⊆J := selected_active_subset D hD x hx ha hc y hy
  have hJ : J.card=13 := liveBlock_card D x ha
  have hS : S.card=7 := hseven
  have ht : D.swap12.wt1 y≤(D.swap12.eval.contract1 y).rank+1 := by
    rw [h12,hy6]
    change D.wt2 y≤7
    omega
  rcases D.swap12.near_tight_slice y (h12 ▸ tau_isSymm.contract1_symm _) ht with hzero | hzero
  · have hv : ∀ t∈S,D.a t ⬝ᵥ y=0 := by
      intro t ht
      exact hzero t (mem_filter.1 ht).2 y (h12 ▸ mem_radical.1 (self_mem_radical tau_isSymm tau_alt y))
    have hh := inside_card_le_complement D.a J S hSJ y hv
    rw [hJ,hS] at hh
    change 7≤(inside D.a J y).card at hA
    omega
  · have hv : ∀ t∈S,D.c t ⬝ᵥ y=0 := by
      intro t ht
      exact hzero t (mem_filter.1 ht).2 y (h12 ▸ mem_radical.1 (self_mem_radical tau_isSymm tau_alt y))
    have hh := inside_card_le_complement D.c J S hSJ y hv
    rw [hJ,hS] at hh
    change 7≤(inside D.c J y).card at hC
    omega

end Sl3Rank.Sl3.FlagTen
#print axioms Sl3Rank.Sl3.FlagTen.opposite_inside_floors
#print axioms Sl3Rank.Sl3.FlagTen.selected_not_seven
