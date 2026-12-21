import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18.Absorption
import sl3_F_2.pencil_capacity18.Records

namespace Sl3Rank.Sl3.P3H4Pencil
open Matrix Finset Bits Sat.SharedCounters
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem pencil_second_zero (M N : Matrix (Fin 8) (Fin 8) F2)
    (hM : M.IsSymm) (hN : N.IsSymm) (x : Fin 8 → F2)
    (hxM : M*ᵥx=0) (hxN : N*ᵥx=0) : (pencilT M N).contract2 x=0 := by
  ext i k
  rw [Tensor3.contract2_apply]
  fin_cases i
  · simp only [pencilT,Fin.isValue,ite_true]
    calc
      (∑ j,x j*M j k)=(∑ j,M k j*x j) := by
        apply Finset.sum_congr rfl
        intro j hj
        rw [hM.apply k j,mul_comm]
      _ = 0 := congrFun hxM k
  · simp only [pencilT,Fin.isValue,ite_false,Fin.reduceEq]
    calc
      (∑ j,x j*N j k)=(∑ j,N k j*x j) := by
        apply Finset.sum_congr rfl
        intro j hj
        rw [hN.apply k j,mul_comm]
      _ = 0 := congrFun hxN k

theorem pencil_third_zero (M N : Matrix (Fin 8) (Fin 8) F2)
    (z : Fin 8 → F2) (hzM : M*ᵥz=0) (hzN : N*ᵥz=0) : (pencilT M N).contract3 z=0 := by
  ext i j
  rw [Tensor3.contract3_apply]
  fin_cases i
  · simpa [pencilT,Matrix.mulVec,dotProduct,mul_comm] using congrFun hzM j
  · simpa [pencilT,Matrix.mulVec,dotProduct,mul_comm] using congrFun hzN j

/-- The actual sl3 pencil rank and radical hypotheses instantiate the whole
generic absorption core. The caller supplies only an actual nine-term
expression for the specified pencil and the two original nonzero words. -/
theorem actual_pencil_two_radicals (p : PencilRec) (hp : p.geometryOK=true) (hb : 8≤p.bound)
    (D : Decomp (Fin 2) (Fin 8) (Fin 8) 9)
    (hD : D.eval=pencilT (tau.contract1 (vec 8 p.x)) (tau.contract1 (vec 8 p.y)))
    (x z : Fin 8 → F2)
    (hx0 : tau.contract1 (vec 8 p.x)*ᵥx=0) (hx1 : tau.contract1 (vec 8 p.y)*ᵥx=0)
    (hz0 : tau.contract1 (vec 8 p.x)*ᵥz=0) (hz1 : tau.contract1 (vec 8 p.y)*ᵥz=0)
    (hBx : ∃ t,D.b t ⬝ᵥ x≠0) (hCz : ∃ t,D.c t ⬝ᵥ z≠0) :
    ∃ k,D.a k=0 ∧ D.b k ⬝ᵥ x=1 ∧ D.c k ⬝ᵥ z=1 ∧
      ∀ t,t≠k → D.b t ⬝ᵥ x=0 ∧ D.c t ⬝ᵥ z=0 := by
  have hr := hb.trans (p.plane_bound hp)
  rw [rrank_plane_eq] at hr
  have hm : 9-1≤D.eval.rank := by rw [hD];exact hr
  have hx : D.eval.contract2 x=0 := by
    rw [hD]
    exact pencil_second_zero _ _ (tau_isSymm.contract1_symm _) (tau_isSymm.contract1_symm _) x hx0 hx1
  have hz : D.eval.contract3 z=0 := by
    rw [hD]
    exact pencil_third_zero _ _ z hz0 hz1
  exact D.two_zero_slices_force_common_single_slot hm x z hx hz hBx hCz

end Sl3Rank.Sl3.P3H4Pencil
#print axioms Sl3Rank.Sl3.P3H4Pencil.pencil_second_zero
#print axioms Sl3Rank.Sl3.P3H4Pencil.pencil_third_zero
#print axioms Sl3Rank.Sl3.P3H4Pencil.actual_pencil_two_radicals
