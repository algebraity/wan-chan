import sl3_F_2.multiset_floor_chain.PointBridge
import sl3_F_2.multiset_floor_chain.UApplication

namespace Sl3Rank.Sl3
open Matrix Bits Sl3Rank.Sat
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000
deriving instance DecidableEq for PointCover

def pointPairsOK (fl eff : List ℕ) (L : ℕ) (pairs : List (PointCover × UApplication)) : Bool :=
  pairs.all (fun v => decide (L+v.1.floor ≤ v.2.bound ∧
    v.1.a=v.2.g.a ∧ v.1.b=v.2.g.b ∧ v.1.c=v.2.g.c) && uApplicationOK fl eff v.2)

theorem pointPairs_excludes (fl eff : List ℕ) (hB : ChainBounds fl eff) (hC3 : C3Bounds)
    (p : PointProjection) (hp : pointProjectionOK p = true) (L : ℕ)
    (pairs : List (PointCover × UApplication)) (hcover : pairs.map Prod.fst = p.covers)
    (hpairs : pointPairsOK fl eff L pairs = true)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 17) (hD : D.eval = T) (m : Fin 3)
    (hnz : ∀ t, famT D m t ≠ 0)
    (hL : liveF (famT D m) (vec 8 p.x) (vec 8 p.y) = L) (hslots : p.slots+L=17)
    (hUnsat : (toCNF (Point.encode 6 p.slots p.constraints)).Unsat) : False := by
  apply pointProjection_excludes_live (famT D m) hnz p hp L hL hslots
  · intro c hc
    rw [← hcover] at hc
    obtain ⟨v,hv,rfl⟩ := List.mem_map.1 hc
    have h := List.all_eq_true.1 hpairs v hv
    simp only [Bool.and_eq_true] at h
    obtain ⟨harith,ha,hb,hc⟩ := of_decide_eq_true h.1
    rw [ha,hb,hc]
    exact harith.trans (uApplication_sound fl eff hB hC3 v.2 h.2 D hD m)
  · exact hUnsat
end Sl3Rank.Sl3
#print axioms Sl3Rank.Sl3.pointPairs_excludes
