import sl3_F_2.plane65_capacity11_19.Basic
import Sl3Rank.Floor8

namespace Sl3Rank
open Matrix
set_option maxHeartbeats 800000

/-- A common radical binary plane with all three contraction ranks at least6
has at least11 live factors in every mode of a decomposition of length≤19. -/
theorem plane_common_live_ge_eleven {ι : Type*} [Fintype ι] [DecidableEq ι]
    {τ : Tensor3 ι ι ι} (hS : τ.IsSymm) {r : ℕ} (hr : r ≤ 19)
    (D : Decomp ι ι ι r) (hD : D.eval = τ) (x y : ι → F2)
    (hWx : plane x y ≤ radical τ x) (hWy : plane x y ≤ radical τ y)
    (hWz : plane x y ≤ radical τ (x+y))
    (hdx : 6 ≤ (τ.contract1 x).rank) (hdy : 6 ≤ (τ.contract1 y).rank)
    (hdz : 6 ≤ (τ.contract1 (x+y)).rank)
    (hρ : 8 ≤ τ.rrank (plane x y) ⊤ ⊤) : 11 ≤ planeLive D.a x y := by
  have hxx : x+x=0 := by funext i;exact F2.add_self (x i)
  have hyy : y+y=0 := by funext i;exact F2.add_self (y i)
  have hxz : x+(x+y)=y := by rw [← add_assoc,hxx,zero_add]
  have hyz : y+(x+y)=x := by rw [add_comm x y,← add_assoc,hyy,zero_add]
  have hzx : (x+y)+x=y := by rw [add_comm (x+y) x,hxz]
  have hzy : (x+y)+y=x := by rw [add_assoc,hyy,add_zero]
  have hxyplane : plane y x=plane x y := Sl3.plane_comm _ _
  have hxzplane : plane x (x+y)=plane x y := Sl3.plane_add _ _
  have hyzplane : plane y (x+y)=plane x y := by
    rw [add_comm x y,Sl3.plane_add,Sl3.plane_comm]
  have hzxplane : plane (x+y) x=plane x y := by rw [Sl3.plane_comm,hxzplane]
  have hzyplane : plane (x+y) y=plane x y := by rw [Sl3.plane_comm,hyzplane]
  have hsep : ∀ u v, plane u v=plane x y → plane x y≤radical τ u →
      plane x y≤radical τ v → plane x y≤radical τ (u+v) →
      6≤(τ.contract1 u).rank → 6≤(τ.contract1 v).rank →
      6≤(τ.contract1 (u+v)).rank → D.wt1 u=6 → 8≤D.wt1 v := by
    intro u v hp hu hv huv hdu hdv hduv h6
    by_contra hn
    exact plane_tight_near_impossible hS hr D hD u v
      (hp ▸ hu) (hp ▸ hv) (hp ▸ huv) hdu hdv hduv (hp ▸ hρ) h6 (by omega)
  have hfa : 6≤D.wt1 x := hdx.trans (hD ▸ D.rank_contract1_le_wt1 x)
  have hfb : 6≤D.wt1 y := hdy.trans (hD ▸ D.rank_contract1_le_wt1 y)
  have hfc : 6≤D.wt1 (x+y) := hdz.trans (hD ▸ D.rank_contract1_le_wt1 (x+y))
  have hsum := D.weight_sum_eq x y
  change D.wt1 x+D.wt1 y+D.wt1 (x+y)=2*planeLive D.a x y at hsum
  exact live11_of_tight_separation _ _ _ _ hfa hfb hfc hsum
    (hsep x y rfl hWx hWy hWz hdx hdy hdz)
    (hsep x (x+y) hxzplane hWx hWz (by simpa only [hxz] using hWy) hdx hdz
      (by simpa only [hxz] using hdy))
    (hsep y x hxyplane hWy hWx (by simpa only [add_comm y x] using hWz)
      hdy hdx (by simpa only [add_comm y x] using hdz))
    (hsep y (x+y) hyzplane hWy hWz (by simpa only [hyz] using hWx) hdy hdz
      (by simpa only [hyz] using hdx))
    (hsep (x+y) x hzxplane hWz hWx (by simpa only [hzx] using hWy) hdz hdx
      (by simpa only [hzx] using hdy))
    (hsep (x+y) y hzyplane hWz hWy (by simpa only [hzy] using hWx) hdz hdy
      (by simpa only [hzy] using hdx))

end Sl3Rank
#print axioms Sl3Rank.plane_common_live_ge_eleven
