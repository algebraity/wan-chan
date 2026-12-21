import sl3_F_2.flag_minimal_live13_middle_ten18.Opposites

namespace Sl3Rank.Sl3.FlagTen
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

theorem third_inactive_on_liveBlock (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5)
    (t : Fin 18) (ht : t∈liveBlock D (vec 8 x)) : D.c t ⬝ᵥ vec 8 x=0 := by
  have hJ := liveBlock_swap13 D hD x hx ha hc
  have ht' : t∈liveBlock D.swap12.swap23.swap12 (vec 8 x) := by rw [hJ];exact ht
  exact first_inactive_on_liveBlock D.swap12.swap23.swap12 (vec 8 x) t ht'

/-- Choose the regular point where the first common frame evaluates zero.
Both opposite restrictions on J keep their evaluation at y. -/
theorem zero_frame_regular (p : Geom) (hp : p.good)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 p.x)=5) (hc : D.wt3 (vec 8 p.x)=5) :
    ∃ w : Fin 8 → F2,(tau.contract1 w).rank=6 ∧ vec 8 p.x∈radical tau w ∧
      (∀ t∈activeSlots D.a (vec 8 p.x),D.a t ⬝ᵥ w=0) ∧
      ∀ t∈liveBlock D (vec 8 p.x),D.a t ⬝ᵥ w=D.a t ⬝ᵥ vec 8 p.y ∧ D.c t ⬝ᵥ w=D.c t ⬝ᵥ vec 8 p.y := by
  obtain ⟨u,hu⟩ := frame_common_first D hD p.x hp.1 ha hc p.R (p.R_rank hp) (p.rows_mem hp)
    (vec 8 p.y) (p.y_mem hp)
  rcases F2.eq_zero_or_eq_one u with h0 | h1
  · exact ⟨vec 8 p.y,p.y_rank hp,p.x_mem_y hp,fun t ht => (hu t ht).trans h0,fun _ _ => ⟨rfl,rfl⟩⟩
  · refine ⟨vec 8 p.z,p.z_rank hp,p.x_mem_z hp,?_,?_⟩
    · intro t ht
      rw [← p.add_eq hp,dotProduct_add,(mem_filter.1 ht).2,(hu t ht).trans h1]
      decide +kernel
    · intro t ht
      rw [← p.add_eq hp,dotProduct_add,dotProduct_add,first_inactive_on_liveBlock D _ t ht,
        third_inactive_on_liveBlock D hD p.x hp.1 ha hc t ht,zero_add,zero_add]
      exact ⟨rfl,rfl⟩

/-- A selected tight six regular slice leaves a seven-slot complementary
support in both opposite families. -/
theorem tight_six_pattern (p : Geom) (hp : p.good)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 p.x)=5) (hc : D.wt3 (vec 8 p.x)=5) (hk : 8≤D.wt2 (vec 8 p.x))
    (h6 : D.wt2 (vec 8 p.y)=6) :
    inside D.a (liveBlock D (vec 8 p.x)) (vec 8 p.y)=
      liveBlock D (vec 8 p.x)\activeSlots D.b (vec 8 p.y) ∧
    inside D.c (liveBlock D (vec 8 p.x)) (vec 8 p.y)=
      liveBlock D (vec 8 p.x)\activeSlots D.b (vec 8 p.y) := by
  classical
  let J := liveBlock D (vec 8 p.x)
  let S := activeSlots D.b (vec 8 p.y)
  have hSJ : S⊆J := selected_active_subset D hD p.x hp.1 ha hc _ (p.y_mem hp)
  have hJ : J.card=13 := liveBlock_card D p.x ha
  have hS : S.card=6 := h6
  have hT : (J\S).card=7 := by rw [card_sdiff_of_subset hSJ,hJ,hS]
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have htight : D.swap12.wt1 (vec 8 p.y)≤(D.swap12.eval.contract1 (vec 8 p.y)).rank := by
    rw [h12,p.y_rank hp]
    change D.wt2 (vec 8 p.y)≤6
    omega
  have hv (t : Fin 18) (ht : t∈S) : D.a t ⬝ᵥ vec 8 p.y=0 ∧ D.c t ⬝ᵥ vec 8 p.y=0 :=
    D.swap12.tight_slice _ (h12 ▸ tau_isSymm.contract1_symm _) htight t (mem_filter.1 ht).2
      (vec 8 p.y) (h12 ▸ mem_radical.1 (self_mem_radical tau_isSymm tau_alt _))
  obtain ⟨hA,hC⟩ := opposite_inside_floors p hp D hD ha hc hk
  have sub (f : Fin 18 → Fin 8 → F2) (hf : ∀ t∈S,f t ⬝ᵥ vec 8 p.y=0) : inside f J (vec 8 p.y)⊆J\S := by
    intro t ht
    refine mem_sdiff.2 ⟨(mem_filter.1 ht).1,?_⟩
    intro hS
    exact zero_ne_one ((hf t hS).symm.trans (mem_filter.1 ht).2)
  exact ⟨eq_of_subset_of_card_le (sub D.a (fun t ht => (hv t ht).1)) (by rw [hT];exact hA),
    eq_of_subset_of_card_le (sub D.c (fun t ht => (hv t ht).2)) (by rw [hT];exact hC)⟩

/-- The tight-six pattern creates an opposite near-seven slice whose
radical confinement would force the middle FLAG weight at most six. -/
theorem selected_not_six (p : Geom) (hp : p.good)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 p.x)=5) (hc : D.wt3 (vec 8 p.x)=5) (hk : 8≤D.wt2 (vec 8 p.x)) :
    D.wt2 (vec 8 p.y)≠6 := by
  classical
  intro h6
  let I := activeSlots D.a (vec 8 p.x)
  let J := liveBlock D (vec 8 p.x)
  let S := activeSlots D.b (vec 8 p.y)
  let T := J\S
  have hSJ : S⊆J := selected_active_subset D hD p.x hp.1 ha hc _ (p.y_mem hp)
  have hJ : J.card=13 := liveBlock_card D p.x ha
  have hS : S.card=6 := h6
  have hT : T.card=7 := by rw [card_sdiff_of_subset hSJ,hJ,hS]
  obtain ⟨hA,hC⟩ := tight_six_pattern p hp D hD ha hc hk h6
  change inside D.a J (vec 8 p.y)=T at hA
  change inside D.c J (vec 8 p.y)=T at hC
  obtain ⟨w,hw6,hxw,hI0,hweq⟩ := zero_frame_regular p hp D hD ha hc
  have hAw : activeSlots D.a w=T := by
    apply le_antisymm
    · intro t ht
      have htJ : t∈J := by
        refine mem_sdiff.2 ⟨mem_univ _,?_⟩
        intro htI
        exact zero_ne_one ((hI0 t htI).symm.trans (mem_filter.1 ht).2)
      rw [← hA]
      exact mem_filter.2 ⟨htJ,((hweq t htJ).1).symm.trans (mem_filter.1 ht).2⟩
    · intro t ht
      have htA : t∈inside D.a J (vec 8 p.y) := by rw [hA];exact ht
      have htJ := (mem_filter.1 htA).1
      exact mem_filter.2 ⟨mem_univ _,((hweq t htJ).1).trans (mem_filter.1 htA).2⟩
  have hCw (t : Fin 18) (ht : t∈T) : D.c t ⬝ᵥ w=1 := by
    have htC : t∈inside D.c J (vec 8 p.y) := by rw [hC];exact ht
    exact ((hweq t (mem_filter.1 htC).1).2).trans (mem_filter.1 htC).2
  have hw7 : D.wt1 w=7 := by change (activeSlots D.a w).card=7;rw [hAw,hT]
  have hnear : D.wt1 w≤(D.eval.contract1 w).rank+1 := by rw [hD,hw6,hw7]
  have hBT : ∀ t∈T,D.b t ⬝ᵥ vec 8 p.x=0 := by
    rcases D.near_tight_slice w (hD ▸ tau_isSymm.contract1_symm _) hnear with hB | hC'
    · intro t ht
      have htA : t∈activeSlots D.a w := by rw [hAw];exact ht
      exact hB t (mem_filter.1 htA).2 _ (hD ▸ mem_radical.1 hxw)
    · have hTne : T.Nonempty := card_pos.1 (by rw [hT];omega)
      obtain ⟨t,ht⟩ := hTne
      have htA : t∈activeSlots D.a w := by rw [hAw];exact ht
      have hh := hC' t (mem_filter.1 htA).2 w (hD ▸ mem_radical.1 (self_mem_radical tau_isSymm tau_alt w))
      exact False.elim (zero_ne_one (hh.symm.trans (hCw t ht)))
  have hsub : activeSlots D.b (vec 8 p.x)⊆S := by
    intro t ht
    by_contra hn
    by_cases htI : t∈I
    · have hs := shared_five_block D hD p.x hp.1 ha hc
      have hzeroI : t∈zeroSlots D.b (radical tau (vec 8 p.x)) := by rw [← hs.1];exact htI
      have hz := (mem_filter.1 hzeroI).2 _ (self_mem_radical tau_isSymm tau_alt _)
      exact zero_ne_one (hz.symm.trans (mem_filter.1 ht).2)
    · have htT : t∈T := mem_sdiff.2 ⟨mem_sdiff.2 ⟨mem_univ _,htI⟩,hn⟩
      exact zero_ne_one ((hBT t htT).symm.trans (mem_filter.1 ht).2)
  have hh := card_le_card hsub
  change D.wt2 (vec 8 p.x)≤S.card at hh
  omega

end Sl3Rank.Sl3.FlagTen
#print axioms Sl3Rank.Sl3.FlagTen.selected_not_six
