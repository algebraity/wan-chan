import sl3_F_2.multiset_floor_chain.UFormat

namespace Sl3Rank.Sl3
open Bits Finset Matrix PC

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 100000 in
theorem uRows_sound (fl eff : List ℕ) (hB : ChainBounds fl eff)
    (g : UGeometry) (hg : uGeometryOK g = true)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 17) (hD : D.eval = T) (m : Fin 3) :
    ∀ i : Fin 14, (uRowFloors fl eff g).getD i 0 ≤
      uMeasure (famT D m) (vec 8 g.a) (vec 8 g.b) (vec 8 g.c) i := by
  simp only [uGeometryOK,Bool.and_eq_true] at hg
  have hp : ∀ j : Fin 7,
      chainPointFloor fl ((uPointNums g).getD j 0) ≤
        wtF (famT D m) (vec 8 ((uPointNums g).getD j 0)) := by
    intro j
    have hn := of_decide_eq_true (List.all_eq_true.1 hg.1 _
      (getD_mem_of_lt 0 (by simp [uPointNums];exact j.2)))
    exact (hB D hD m).1 _ hn.2 (by omega)
  have hq : ∀ j : Fin 7,
      eff.getD (g.witnesses.getD j 0 / 336) 0 ≤
        liveF (famT D m) (vec 8 ((uPlaneNums g).getD j (0,0)).1)
          (vec 8 ((uPlaneNums g).getD j (0,0)).2) := by
    intro j
    have hj := List.all_eq_true.1 hg.2 j (List.mem_range.2 j.2)
    simp only [Bool.and_eq_true,decide_eq_true_eq] at hj
    exact chain_plane_floor fl eff hB D hD m _ _ _ hj.1 hj.2
  have h0 := hp 0;have h1 := hp 1;have h2 := hp 2;have h3 := hp 3
  have h4 := hp 4;have h5 := hp 5;have h6 := hp 6
  have h7 := hq 0;have h8 := hq 1;have h9 := hq 2;have h10 := hq 3
  have h11 := hq 4;have h12 := hq 5;have h13 := hq 6
  simp [uPointNums,uPlaneNums,vec_xor] at h0 h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11 h12 h13
  intro i
  rw [uMeasure_actualRows]
  fin_cases i
  all_goals simp [uRowFloors,uActualRows]
  · exact h0
  · exact h1
  · exact h2
  · exact h3
  · exact h4
  · exact h5
  · exact h6
  · exact h7
  · exact h8
  · exact h9
  · exact h10
  · exact h11
  · exact h12
  · exact h13

/-- All premises of the U dual inference are discharged from a valid chain state
and exact finite geometry; only the accepted arithmetic certificate remains. -/
theorem u_dual_step (fl eff : List ℕ) (hB : ChainBounds fl eff)
    (g : UGeometry) (hg : uGeometryOK g = true) (c : UCoverCert) (hc : uCoverCertOK c = true)
    (hrhs : ∀ i : Fin 14, c.b i ≤ ((uRowFloors fl eff g).getD i 0 : ℤ))
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 17) (hD : D.eval = T) (m : Fin 3) :
    c.bound ≤ live3F (famT D m) (vec 8 g.a) (vec 8 g.b) (vec 8 g.c) := by
  exact uCoverCert_sound c hc (famT D m) _ _ _ (fun i =>
    (hrhs i).trans (Int.ofNat_le.2 (uRows_sound fl eff hB g hg D hD m i)))

end Sl3Rank.Sl3
#print axioms Sl3Rank.Sl3.u_dual_step
