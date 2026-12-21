import sl3_F_2.flag_near5_double_ten_residual18.PairTransport

namespace Sl3Rank.Sl3.FlagDoubleTen
open Matrix Finset Bits PC FlagFour DoubleTen
set_option maxHeartbeats 3600000
set_option maxRecDepth 100000

/-- Actual automorphism transport of the full canonical double-ten argument.
No ambient GL8, factor normalization or finite frame catalogue is assumed. -/
theorem two_fives_and_commuting_five_impossible_eighteen
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x y : ℕ) (hx : x∈flagsL) (hy : y∈flagsL) (hne : x≠y)
    (hyW : vec 8 y∈radical tau (vec 8 x))
    (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5) (hay : D.wt1 (vec 8 y)=5) : False := by
  obtain ⟨p,hp,hpx,hpy⟩ := pairs_cover_checked x hx y hy hne (mem_radical.1 hyW)
  have hfacts := p.facts hp
  let G := autMat p.imgs
  let E := D.map G G G
  have hE : E.eval=tau := by rw [Decomp.eval_map,hD,autMat_inv (p.imgs_mem hp)]
  have hxmap : vec 8 1 ᵥ* G=vec 8 x := by rw [← hpx];exact hfacts.2.1
  have hymap : vec 8 2 ᵥ* G=vec 8 y := by rw [← hpy];exact hfacts.2.2
  have wx := FlagNine.map_weights D G (vec 8 1)
  have wy := FlagNine.map_weights D G (vec 8 2)
  rw [hxmap] at wx
  rw [hymap] at wy
  exact canonical_impossible E hE (wx.1.trans ha) (wx.2.2.trans hc) (wy.1.trans hay)

/-- A family cannot have point weight five at two distinct commuting physical
FLAGs in any ordinary actual decomposition with at most eighteen terms. -/
theorem commuting_fives_impossible {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x y : ℕ) (hx : x∈flagsL) (hy : y∈flagsL) (hne : x≠y)
    (hyW : vec 8 y∈radical tau (vec 8 x))
    (ha : D.wt1 (vec 8 x)=5) (hay : D.wt1 (vec 8 y)=5) : False := by
  rcases FlagHighProfile.five_profile_exact_ten hr D hD x hx ha with ⟨hb,_⟩ | ⟨_,hc⟩
  · have h23 : D.swap23.eval=tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
    have hl := middle_live_thirteen hr D.swap23 h23 x hx ha hb
    have he := length_eighteen hr D.swap23 h23 x hx ha hl
    subst r
    exact two_fives_and_commuting_five_impossible_eighteen D.swap23 h23 x y hx hy hne hyW ha hb hay
  · have hl := middle_live_thirteen hr D hD x hx ha hc
    have he := length_eighteen hr D hD x hx ha hl
    subst r
    exact two_fives_and_commuting_five_impossible_eighteen D hD x y hx hy hne hyW ha hc hay

end Sl3Rank.Sl3.FlagDoubleTen
#print axioms Sl3Rank.Sl3.FlagDoubleTen.commuting_fives_impossible
