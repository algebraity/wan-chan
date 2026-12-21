import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionLines
namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits PC FlagFour FlagTen
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

/-- Any common five-frame gives the same inside floor as both paired full
weights. This is the existing inside-seven argument with an arbitrary floor. -/
theorem inside_first_ge_bound (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5)
    (M : Matrix (Fin 4) (Fin 8) F2) (hMrank : M.rank=4)
    (hMmem : ∀ i,M i∈radical tau (vec 8 x)) (y : Fin 8 → F2)
    (hy : y∈radical tau (vec 8 x)) (n : ℕ) (hyn : n≤D.wt1 y)
    (hzn : n≤D.wt1 (vec 8 x+y)) :
    n≤(inside D.a (liveBlock D (vec 8 x)) y).card := by
  classical
  obtain ⟨u,hu⟩ := frame_common_first D hD x hx ha hc M hMrank hMmem y hy
  rcases F2.eq_zero_or_eq_one u with h0 | h1
  · have he := full_active_eq_inside D.a (activeSlots D.a (vec 8 x)) y
      (fun t ht => (hu t ht).trans h0)
    change n≤(activeSlots D.a y).card at hyn
    rw [he] at hyn
    exact hyn
  · have hi0 (t : Fin 18) (ht : t∈activeSlots D.a (vec 8 x)) : D.a t ⬝ᵥ(vec 8 x+y)=0 := by
      rw [dotProduct_add,(mem_filter.1 ht).2,(hu t ht).trans h1]
      decide +kernel
    have he := full_active_eq_inside D.a (activeSlots D.a (vec 8 x)) (vec 8 x+y) hi0
    change n≤(activeSlots D.a (vec 8 x+y)).card at hzn
    rw [he] at hzn
    have hh := inside_add_eq D.a (liveBlock D (vec 8 x)) (vec 8 x) y
      (first_inactive_on_liveBlock D (vec 8 x))
    change n≤(inside D.a (liveBlock D (vec 8 x)) (vec 8 x+y)).card at hzn
    rw [hh] at hzn
    exact hzn

theorem selected_eq_liveBlock (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) : selected D=liveBlock D (vec 8 1) := by
  classical
  have h := (shared_five_block D hD 1 (by decide +kernel) ha hc).1
  unfold liveBlock
  rw [h]
  ext t
  simp only [selected,zeroSlots,mem_filter,mem_univ,true_and,mem_sdiff]
  exact not_congr (R_zero_iff _)

theorem canonical_first_inside_ge_six
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 1))=13) :
    6≤(inside D.a (selected D) (vec 8 2)).card := by
  have hp := canonical_profile D hD hl
  have ha := hp.1
  have hc := hp.2.2.1
  have hgeo : ∀ y∈([2,3] : List ℕ),y∈flagsL ∧ 1≠y ∧ vec 8 y≠0 ∧
      kernel8 1 y=true ∧ rankRows 8 (List.ofFn (contrRows y))=4 := by decide +kernel
  have hw (y : ℕ) (hy : y∈([2,3] : List ℕ)) : 6≤D.wt1 (vec 8 y) := by
    obtain ⟨hflag,hne,hnonzero,hker,hrank⟩ := hgeo y hy
    have hmem := kernel8_sound 1 y hker
    have hs := FlagStrict.five_commuting_strict (by omega) D hD 1 (by decide +kernel) ha
      (vec 8 y) hmem hnonzero
    rw [rank_contract1_vec,hrank] at hs
    have hn : D.wt1 (vec 8 y)≠5 := by
      intro hfive
      exact FlagDoubleTen.commuting_fives_impossible (by omega) D hD 1 y
        (by decide +kernel) hflag hne hmem ha hfive
    omega
  have h2 := hw 2 (by simp)
  have h3 := hw 3 (by simp)
  have hsum : vec 8 1+vec 8 2=vec 8 3 := by decide +kernel
  have hy : vec 8 2∈radical tau (vec 8 1) := kernel8_sound 1 2 (by decide +kernel)
  have hh := inside_first_ge_bound D hD 1 (by decide +kernel) ha hc R
    (by exact canonical.R_rank canonical_good) (by intro i;exact canonical.rows_mem canonical_good i)
    (vec 8 2) hy 6 h2 (by rwa [hsum])
  rwa [← selected_eq_liveBlock D hD ha hc] at hh

/-- Opposite restricted weights count precisely the same selected full terms. -/
theorem selected_opposite_weight
    (T : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (S : Finset (Fin 18))
    (e : Fin 13 ≃ S) (hb : ∀ t,E.b t=Q*ᵥ T.a (e t)) (q : Fin 7 → F2) :
    E.wt2 q=(inside T.a S (q ᵥ* Q)).card := by
  classical
  have hd (t : Fin 13) : E.b t ⬝ᵥ q=T.a (e t) ⬝ᵥ(q ᵥ* Q) := by
    rw [hb t]
    calc
      _ = q ⬝ᵥ(Q*ᵥ T.a (e t)) := dotProduct_comm _ _
      _ = (q ᵥ* Q) ⬝ᵥ T.a (e t) := dotProduct_mulVec _ _ _
      _ = _ := dotProduct_comm _ _
  unfold Decomp.wt2 inside
  apply card_bij (fun t _ => (e t).val)
  · intro t ht
    exact mem_filter.2 ⟨(e t).property,(hd t).symm ▸ (mem_filter.1 ht).2⟩
  · intro t ht v hv htv
    exact e.injective (Subtype.ext htv)
  · intro t ht
    let v : S := ⟨t,(mem_filter.1 ht).1⟩
    refine ⟨e.symm v,?_,?_⟩
    · refine mem_filter.2 ⟨mem_univ _,?_⟩
      rw [hd,e.apply_symm_apply]
      exact (mem_filter.1 ht).2
    · exact congrArg Subtype.val (e.apply_symm_apply v)

theorem canonical_opposite_inside_ge_six
    (T : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hT : T.eval=tau)
    (hl : subspaceLive T.b (radical tau (vec 8 1))=13)
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (S : Finset (Fin 18)) (hS : S=selected T)
    (e : Fin 13 ≃ S) (hb : ∀ t,E.b t=Q*ᵥ T.a (e t)) :
    6≤E.wt2 (vec 7 1) := by
  rw [selected_opposite_weight T E S e hb]
  have hq : vec 7 1 ᵥ* Q=vec 8 2 := by decide +kernel
  rw [hq,hS]
  exact canonical_first_inside_ge_six T hT hl
theorem canonical_third_inside_ge_six
    (T : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hT : T.eval=tau)
    (hl : subspaceLive T.b (radical tau (vec 8 1))=13)
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (S : Finset (Fin 18)) (hS : S=selected T)
    (e : Fin 13 ≃ S) (hc : ∀ t,E.c t=Q*ᵥ T.c (e t)) :
    6≤E.wt3 (vec 7 1) := by
  let U := T.swap12.swap23.swap12
  have hU : U.eval=tau := by
    simp only [U,Decomp.eval_swap12,Decomp.eval_swap23,hT,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  have hSU : S=selected U := hS
  have hh := canonical_opposite_inside_ge_six U hU hl E.swap23 S hSU e hc
  exact hh

end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.canonical_opposite_inside_ge_six

#print axioms Sl3Rank.Sl3.FlagTenCodes.canonical_third_inside_ge_six
