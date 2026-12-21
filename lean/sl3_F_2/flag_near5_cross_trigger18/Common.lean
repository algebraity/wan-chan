import sl3_F_2.flag_commuting_minimal_live_pair18.Main

namespace Sl3Rank.Sl3.FlagCross
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

/-- Canonical basis selection is discharged internally for every physical FLAG. -/
theorem common_third (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5)
    (w : V8) (hw : w∈radical tau (vec 8 x)) :
    ∃ c : F2,∀ t∈activeSlots D.a (vec 8 x),D.c t ⬝ᵥ w=c := by
  obtain ⟨p,hp,hpx⟩ := FlagTen.geometries_cover x hx
  have hpg := p.good_of_ready (List.all_eq_true.1 FlagTen.geometries_ready p hp)
  have hRmem : ∀ i,p.R i∈radical tau (vec 8 x) := by
    intro i
    rw [← hpx]
    exact p.rows_mem hpg i
  exact FlagTen.frame_common_third D hD x hx ha hc p.R (p.R_rank hpg) hRmem w hw

/-- The minimum-live roles at two commuting triggers must switch. -/
theorem switched_profile (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x y : ℕ) (hx : x∈flagsL) (hy : y∈flagsL) (hxy : x≠y)
    (hyW : vec 8 y∈radical tau (vec 8 x))
    (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5) (hay : D.wt1 (vec 8 y)=5) :
    D.wt2 (vec 8 y)=5 ∧ D.wt3 (vec 8 y)=10 := by
  rcases FlagHighProfile.five_profile_exact_ten (by omega) D hD y hy hay with hB | hC
  · exact hB
  · have hlx := middle_live_thirteen (by omega) D hD x hx ha hc
    have hly := middle_live_thirteen (by omega) D hD y hy hay hC.2
    exact False.elim (FlagMinimalPair.two_minima_impossible_eighteen D hD x y hx hy hxy hyW hlx hly)

end Sl3Rank.Sl3.FlagCross
#print axioms Sl3Rank.Sl3.FlagCross.switched_profile
