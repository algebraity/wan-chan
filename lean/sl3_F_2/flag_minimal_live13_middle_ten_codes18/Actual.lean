import sl3_F_2.flag_near5_double_ten_residual18.CrossMode

namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits PC FlagFour FlagTen
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

/-- Exact middle ten and thirteen live slots force both actual regular
companions to have weight exactly eight. -/
theorem regular_eights (p : Geom) (hp : p.good)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 p.x)=5) (hc : D.wt3 (vec 8 p.x)=5) :
    D.wt2 (vec 8 p.y)=8 ∧ D.wt2 (vec 8 p.z)=8 := by
  classical
  have hx := FlagHighProfile.two_fives_middle_eq_ten (by omega) D hD p.x hp.1 ha hc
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

/-- The finite first-code cover's neighbor test is derived from the actual
completion, without a restriction-algorithm or code-catalogue premise. -/
theorem no_neighbor_five {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x y : ℕ) (hx : x∈flagsL) (hy : y∈flagsL) (hne : x≠y)
    (hyW : vec 8 y∈radical tau (vec 8 x))
    (hl : subspaceLive D.b (radical tau (vec 8 x))=13) : D.wt2 (vec 8 y)≠5 := by
  obtain ⟨ha,hc⟩ := FlagFive.minimal_second_weights D x hr hD hx hl
  intro hb
  exact FlagDoubleTen.commuting_any_fives_impossible hr D hD x y hx hy hne hyW
    (Or.inl ha) (Or.inr (Or.inl hb))

def canonical : Geom := ⟨1,34,35,![1,2,32,64]⟩
theorem canonical_good : canonical.good := by decide +kernel

theorem canonical_profile
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 1))=13) :
    D.wt1 (vec 8 1)=5 ∧ D.wt2 (vec 8 1)=10 ∧ D.wt3 (vec 8 1)=5 ∧
    D.wt2 (vec 8 34)=8 ∧ D.wt2 (vec 8 35)=8 ∧
    ∀ y∈[2,3,32,33],D.wt2 (vec 8 y)≠5 := by
  have hx : 1∈flagsL := by decide +kernel
  obtain ⟨ha,hb,hc⟩ := FlagHighProfile.minimal_second_eq_ten (by omega) D hD 1 hx hl
  obtain ⟨hy,hz⟩ := regular_eights canonical canonical_good D hD ha hc
  refine ⟨ha,hb,hc,hy,hz,?_⟩
  have hgeo : ∀ y∈[2,3,32,33],y∈flagsL ∧ 1≠y ∧ tau.contract1 (vec 8 1)*ᵥ vec 8 y=0 := by
    decide +kernel
  intro y hy
  have hg := hgeo y hy
  exact no_neighbor_five (by omega) D hD 1 y hx hg.1 hg.2.1 (mem_radical.2 hg.2.2) hl

end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.canonical_profile
