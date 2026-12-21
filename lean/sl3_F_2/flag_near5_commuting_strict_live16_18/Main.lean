import sl3_F_2.flag_near5_commuting_strict_live16_18.Transport

namespace Sl3Rank.Sl3.FlagStrict
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

/-- Any actual FLAG weight-five family is at least sixteen-live on its own
radical, with no nonzero/distinctness/minimum-six premise. -/
theorem five_own_live_sixteen {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) :
    16≤subspaceLive D.a (radical tau (vec 8 x)) := by
  rcases FlagHighProfile.five_profile_exact_ten hr D hD x hx ha with ⟨hb,_⟩ | ⟨_,hc⟩
  · have h23 : D.swap23.eval=tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
    have hl := middle_live_thirteen hr D.swap23 h23 x hx ha hb
    have he := length_eighteen hr D.swap23 h23 x hx ha hl
    subst r
    exact two_fives_own_live_sixteen D.swap23 h23 x hx ha hb
  · have hl := middle_live_thirteen hr D hD x hx ha hc
    have he := length_eighteen hr D hD x hx ha hl
    subst r
    exact two_fives_own_live_sixteen D hD x hx ha hc

/-- The complete selected-family strictness/live-sixteen interface. -/
theorem five_strict_and_live_sixteen {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) :
    (∀ y : V8,y∈radical tau (vec 8 x) → y≠0 → (tau.contract1 y).rank+1≤D.wt1 y) ∧
    16≤subspaceLive D.a (radical tau (vec 8 x)) :=
  ⟨fun y hy hy0 => five_commuting_strict hr D hD x hx ha y hy hy0,
    five_own_live_sixteen hr D hD x hx ha⟩

end Sl3Rank.Sl3.FlagStrict
#print axioms Sl3Rank.Sl3.FlagStrict.five_own_live_sixteen
#print axioms Sl3Rank.Sl3.FlagStrict.five_strict_and_live_sixteen
