import sl3_F_2.flag_minimal_live13_middle_ten18.Tight

namespace Sl3Rank.Sl3.FlagTen
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

def Geom.swap (p : Geom) : Geom := ⟨p.x,p.z,p.y,p.rows⟩

theorem Geom.swap_good (p : Geom) (hp : p.good) : p.swap.good := by
  rcases hp with ⟨hx,hy,hz,hadd,hyr,hzr,kxy,kxz,kyx,kzx,krows,hrank⟩
  refine ⟨hx,hz,hy,?_,hzr,hyr,kxz,kxy,kzx,kyx,krows,hrank⟩
  change p.y=p.x ^^^ p.z
  rw [hadd]
  simp [← Nat.xor_assoc]

/-- The selected family has at least eight at either regular point whenever
its FLAG weight is at least eight. -/
theorem selected_regular_ge_eight (p : Geom) (hp : p.good)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 p.x)=5) (hc : D.wt3 (vec 8 p.x)=5) (hk : 8≤D.wt2 (vec 8 p.x)) :
    8≤D.wt2 (vec 8 p.y) := by
  obtain ⟨hA,hC⟩ := opposite_inside_floors p hp D hD ha hc hk
  have h6 := selected_not_six p hp D hD ha hc hk
  have h7 := selected_not_seven D hD p.x hp.1 ha hc _ (p.y_mem hp) (p.y_rank hp) hA hC
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hf := D.swap12.rank_contract1_le_wt1 (vec 8 p.y)
  rw [h12,p.y_rank hp] at hf
  change 6≤D.wt2 (vec 8 p.y) at hf
  omega

/-- The universal upper-ten conclusion uses the elementary plane identity;
no lower-ten or R9 obstruction premise enters the proof. -/
theorem two_fives_middle_upper (p : Geom) (hp : p.good)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 p.x)=5) (hc : D.wt3 (vec 8 p.x)=5) : D.wt2 (vec 8 p.x)≤10 := by
  classical
  by_contra hn
  have hk : 8≤D.wt2 (vec 8 p.x) := by omega
  have hy := selected_regular_ge_eight p hp D hD ha hc hk
  have hz := selected_regular_ge_eight p.swap (p.swap_good hp) D hD ha hc hk
  change 8≤D.wt2 (vec 8 p.z) at hz
  have hl := middle_live_thirteen (by omega) D hD p.x hp.1 ha hc
  have hs := D.swap12.weight_sum_eq (vec 8 p.x) (vec 8 p.y)
  change D.wt2 (vec 8 p.x)+D.wt2 (vec 8 p.y)+D.wt2 (vec 8 p.x+vec 8 p.y)=
    2*(univ.filter fun t => D.b t ⬝ᵥ vec 8 p.x≠0 ∨ D.b t ⬝ᵥ vec 8 p.y≠0).card at hs
  rw [p.add_eq hp] at hs
  have hsub : (univ.filter fun t => D.b t ⬝ᵥ vec 8 p.x≠0 ∨ D.b t ⬝ᵥ vec 8 p.y≠0)⊆
      univ.filter (fun t => ¬∀ w∈radical tau (vec 8 p.x),D.b t ⬝ᵥ w=0) := by
    intro t ht
    refine mem_filter.2 ⟨mem_univ _,?_⟩
    intro hv
    rcases (mem_filter.1 ht).2 with hx | hy
    · exact hx (hv _ (self_mem_radical tau_isSymm tau_alt _))
    · exact hy (hv _ (p.y_mem hp))
  have hbnd := card_le_card hsub
  change (univ.filter fun t => D.b t ⬝ᵥ vec 8 p.x≠0 ∨ D.b t ⬝ᵥ vec 8 p.y≠0).card≤
    subspaceLive D.b (radical tau (vec 8 p.x)) at hbnd
  rw [hl] at hbnd
  omega

/-- The upper-ten implication is uniform over all actual FLAGs and ordinary
at-most-eighteen decompositions, including padded zero terms. -/
theorem two_fives_middle_upper_le18 {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5) :
    D.wt2 (vec 8 x)≤10 := by
  have hl := middle_live_thirteen hr D hD x hx ha hc
  have he := length_eighteen hr D hD x hx ha hl
  subst r
  obtain ⟨p,hp,hpx⟩ := geometries_cover x hx
  rw [← hpx] at ha hc ⊢
  exact two_fives_middle_upper p (p.good_of_ready (List.all_eq_true.1 geometries_ready p hp)) D hD ha hc

/-- A selected minimum radical-live family has FLAG point weight at most ten. -/
theorem minimal_middle_upper_le18 {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (hl : subspaceLive D.b (radical tau (vec 8 x))=13) :
    D.wt2 (vec 8 x)≤10 := by
  obtain ⟨ha,hc⟩ := FlagFive.minimal_second_weights D x hr hD hx hl
  exact two_fives_middle_upper_le18 hr D hD x hx ha hc

/-- The point-only implication used by all sixty-three positive guards. -/
theorem all_two_fives_upper {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) (x : ℕ) (hx : x∈flagsL) :
    (D.wt2 (vec 8 x)=5 → D.wt3 (vec 8 x)=5 → D.wt1 (vec 8 x)≤10) ∧
    (D.wt1 (vec 8 x)=5 → D.wt3 (vec 8 x)=5 → D.wt2 (vec 8 x)≤10) ∧
    (D.wt1 (vec 8 x)=5 → D.wt2 (vec 8 x)=5 → D.wt3 (vec 8 x)≤10) := by
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have h23 : D.swap23.eval=tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
  exact ⟨fun hb hc => two_fives_middle_upper_le18 hr D.swap12 h12 x hx hb hc,
    fun ha hc => two_fives_middle_upper_le18 hr D hD x hx ha hc,
    fun ha hb => two_fives_middle_upper_le18 hr D.swap23 h23 x hx ha hb⟩

end Sl3Rank.Sl3.FlagTen
#print axioms Sl3Rank.Sl3.FlagTen.two_fives_middle_upper_le18
#print axioms Sl3Rank.Sl3.FlagTen.minimal_middle_upper_le18

#print axioms Sl3Rank.Sl3.FlagTen.all_two_fives_upper
