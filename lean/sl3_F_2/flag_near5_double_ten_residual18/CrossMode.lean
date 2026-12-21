import sl3_F_2.flag_near5_double_ten_residual18.Main

namespace Sl3Rank.Sl3.FlagDoubleTen
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

/-- The first-family pair exclusion transports to each of the three modes. -/
theorem all_modes_commuting_fives_impossible {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x y : ℕ) (hx : x∈flagsL) (hy : y∈flagsL) (hne : x≠y)
    (hyW : vec 8 y∈radical tau (vec 8 x)) :
    (D.wt1 (vec 8 x)=5 → D.wt1 (vec 8 y)=5 → False) ∧
    (D.wt2 (vec 8 x)=5 → D.wt2 (vec 8 y)=5 → False) ∧
    (D.wt3 (vec 8 x)=5 → D.wt3 (vec 8 y)=5 → False) := by
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have h312 : D.swap23.swap12.eval=tau := by rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq]
  exact ⟨commuting_fives_impossible hr D hD x y hx hy hne hyW,
    commuting_fives_impossible hr D.swap12 h12 x y hx hy hne hyW,
    commuting_fives_impossible hr D.swap23.swap12 h312 x y hx hy hne hyW⟩

/-- Every trigger has at least two five modes. -/
theorem two_five_modes {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) (x : ℕ) (hx : x∈flagsL)
    (hf : D.wt1 (vec 8 x)=5 ∨ D.wt2 (vec 8 x)=5 ∨ D.wt3 (vec 8 x)=5) :
    (D.wt1 (vec 8 x)=5 ∧ D.wt2 (vec 8 x)=5) ∨
    (D.wt1 (vec 8 x)=5 ∧ D.wt3 (vec 8 x)=5) ∨
    (D.wt2 (vec 8 x)=5 ∧ D.wt3 (vec 8 x)=5) := by
  have hp := FlagFive.all_profiles hr D hD x hx
  rcases hf with ha | hb | hc
  · rcases hp.1 ha with ⟨hb,_,_⟩ | ⟨hc,_,_⟩
    · exact Or.inl ⟨ha,hb⟩
    · exact Or.inr (Or.inl ⟨ha,hc⟩)
  · rcases hp.2.1 hb with ⟨ha,_,_⟩ | ⟨hc,_,_⟩
    · exact Or.inl ⟨ha,hb⟩
    · exact Or.inr (Or.inr ⟨hb,hc⟩)
  · rcases hp.2.2 hc with ⟨ha,_,_⟩ | ⟨hb,_,_⟩
    · exact Or.inr (Or.inl ⟨ha,hc⟩)
    · exact Or.inr (Or.inr ⟨hb,hc⟩)

/-- Two commuting FLAG trigger locations share a mode, and hence are impossible. -/
theorem commuting_any_fives_impossible {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x y : ℕ) (hx : x∈flagsL) (hy : y∈flagsL) (hne : x≠y)
    (hyW : vec 8 y∈radical tau (vec 8 x))
    (hfx : D.wt1 (vec 8 x)=5 ∨ D.wt2 (vec 8 x)=5 ∨ D.wt3 (vec 8 x)=5)
    (hfy : D.wt1 (vec 8 y)=5 ∨ D.wt2 (vec 8 y)=5 ∨ D.wt3 (vec 8 y)=5) : False := by
  have hpair := all_modes_commuting_fives_impossible hr D hD x y hx hy hne hyW
  have htx := two_five_modes hr D hD x hx hfx
  have hty := two_five_modes hr D hD y hy hfy
  rcases htx with ⟨hax,hbx⟩ | ⟨hax,hcx⟩ | ⟨hbx,hcx⟩ <;>
    rcases hty with ⟨hay,hby⟩ | ⟨hay,hcy⟩ | ⟨hby,hcy⟩
  all_goals first | exact hpair.1 hax hay | exact hpair.2.1 hbx hby | exact hpair.2.2 hcx hcy

end Sl3Rank.Sl3.FlagDoubleTen
#print axioms Sl3Rank.Sl3.FlagDoubleTen.commuting_any_fives_impossible
