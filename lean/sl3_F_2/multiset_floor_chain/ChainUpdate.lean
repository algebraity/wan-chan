import sl3_F_2.multiset_floor_chain.State
namespace Sl3Rank.Sl3
open Bits Matrix
set_option maxHeartbeats 8000000

theorem chain_fano_upgrade (fl eff fl' eff' : List ℕ) (o bound : ℕ)
    (hB : ChainBounds fl eff)
    (hn : 0 < (chainPlaneRep o).1 ∧ (chainPlaneRep o).1 < 256 ∧
      0 < (chainPlaneRep o).2.1 ∧ (chainPlaneRep o).2.1 < 256 ∧
      0 < ((chainPlaneRep o).1 ^^^ (chainPlaneRep o).2.1) ∧
      ((chainPlaneRep o).1 ^^^ (chainPlaneRep o).2.1) < 256)
    (harith : 2*bound ≤ chainPointFloor fl (chainPlaneRep o).1 +
      chainPointFloor fl (chainPlaneRep o).2.1 +
      chainPointFloor fl ((chainPlaneRep o).1 ^^^ (chainPlaneRep o).2.1)+1)
    (hfl : ∀ n : Fin 256, chainPointFloor fl' n ≤ chainPointFloor fl n)
    (heff : ∀ j : Fin 70, eff'.getD j 0 ≤ if (j : ℕ)=o then bound else eff.getD j 0) :
    ChainBounds fl' eff' := by
  apply chain_plane_upgrade fl eff fl' eff' o bound hB _ hfl heff
  intro D hD m
  obtain ⟨hx0,hx256,hy0,hy256,hz0,hz256⟩ := hn
  have hx := (hB D hD m).1 _ hx256 (by omega)
  have hy := (hB D hD m).1 _ hy256 (by omega)
  have hz := (hB D hD m).1 _ hz256 (by omega)
  have hw := plane_weight_identity (famT D m) (vec 8 (chainPlaneRep o).1) (vec 8 (chainPlaneRep o).2.1)
  rw [← vec_xor] at hw
  change bound ≤ liveF (famT D m) (vec 8 (chainPlaneRep o).1) (vec 8 (chainPlaneRep o).2.1)
  omega

theorem chain_plane_exclusion_upgrade (fl eff fl' eff' : List ℕ) (o L : ℕ)
    (hB : ChainBounds fl eff) (hmin : L ≤ eff.getD o 0) (ho : o < 70)
    (hex : ∀ (D : Decomp (Fin 8) (Fin 8) (Fin 8) 17), D.eval = T → ∀ m : Fin 3,
      chainPlaneRepValue (famT D m) o = L → False)
    (hfl : ∀ n : Fin 256, chainPointFloor fl' n ≤ chainPointFloor fl n)
    (heff : ∀ j : Fin 70, eff'.getD j 0 ≤ if (j : ℕ)=o then L+1 else eff.getD j 0) :
    ChainBounds fl' eff' := by
  apply chain_plane_upgrade fl eff fl' eff' o (L+1) hB _ hfl heff
  intro D hD m
  have h := (hB D hD m).2 o ho (PC.autImgs.getD 0 [])
    (getD_mem_of_lt [] (by rw [autImgs_length];decide))
  have hid : autMat (PC.autImgs.getD 0 []) = (1 : Matrix (Fin 8) (Fin 8) F2) := by
    decide +kernel
  have hv : ∀ n, vec 8 (applyAut (PC.autImgs.getD 0 []) n) = vec 8 n := by
    intro n
    rw [vec_applyAut,hid,Matrix.vecMul_one]
  change eff.getD o 0 ≤ liveF (famT D m)
    (vec 8 (applyAut (PC.autImgs.getD 0 []) (chainPlaneRep o).1))
    (vec 8 (applyAut (PC.autImgs.getD 0 []) (chainPlaneRep o).2.1)) at h
  rw [hv,hv] at h
  change eff.getD o 0 ≤ chainPlaneRepValue (famT D m) o at h
  by_contra hn
  apply hex D hD m
  omega

theorem chain_point_exclusion_upgrade (fl eff fl' eff' : List ℕ) (c L : ℕ)
    (hB : ChainBounds fl eff)
    (hnum : 0 < chainClassRep c ∧ chainClassRep c < 256)
    (hmin : L ≤ chainPointFloor fl (chainClassRep c))
    (hex : ∀ (D : Decomp (Fin 8) (Fin 8) (Fin 8) 17), D.eval = T → ∀ m : Fin 3,
      wtF (famT D m) (vec 8 (chainClassRep c)) = L → False)
    (hfl : ∀ n : Fin 256, chainPointFloor fl' n ≤
      if chainClassIndex n=c then L+1 else chainPointFloor fl n)
    (heff : ∀ j : Fin 70, eff'.getD j 0 ≤ eff.getD j 0) : ChainBounds fl' eff' := by
  apply chain_point_upgrade fl eff fl' eff' c (L+1) hB _ hfl heff
  intro D hD m
  have h := (hB D hD m).1 _ hnum.2 (by omega)
  by_contra hn
  apply hex D hD m
  omega
end Sl3Rank.Sl3
