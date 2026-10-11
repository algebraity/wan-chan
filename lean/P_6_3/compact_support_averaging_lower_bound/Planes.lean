import P_6_3.compact_support_averaging_lower_bound.Averaging

namespace TanukiP63.Support
noncomputable section
set_option maxHeartbeats 0

/-- The four projective directions of an actual two-dimensional F3 input list. -/
def directions : Fin 4 → Fin 2 → F3 := ![![1,0],![0,1],![1,1],![1,2]]

def directionFamily : Fin 4 → Fin 1 → Fin 2 → F3 := fun k _ => directions k

theorem directions_nonzero : ∀ k : Fin 4,directions k≠0 := by
  unfold directions
  decide +kernel

/-- Includes the zero restricted functional: it is active on no direction. -/
theorem direction_activity : ActivityCap directionFamily 3 := by
  unfold ActivityCap activityCount Activity directionFamily directions
  decide +kernel

/-- A left inverse of a2×2 actual input-coordinate minor proves independent
plane directions without an RREF or seed-composition premise. -/
theorem input_minor_injective (e : Fin 2 → VecIn) (rows : Fin 2 → Fin 6)
    (inv : Matrix (Fin 2) (Fin 2) F3)
    (hi : inv*Matrix.of (fun i j : Fin 2 => e j (rows i))=1) : Function.Injective (combine e) := by
  intro x y hxy
  let m : Matrix (Fin 2) (Fin 2) F3 := fun i j => e j (rows i)
  have heval : ∀ z : Fin 2 → F3,∀ i,m.mulVec z i=combine e z (rows i) := by
    intro z i
    change (∑ j : Fin 2,e j (rows i)*z j)=∑ j : Fin 2,z j*e j (rows i)
    apply Finset.sum_congr rfl
    intro j _
    ring
  have hh : m.mulVec x=m.mulVec y := by
    funext i
    exact (heval x i).trans ((congrFun hxy (rows i)).trans (heval y i).symm)
  have hi' : inv*m=1 := hi
  have hx := congrArg inv.mulVec hh
  rw [Matrix.mulVec_mulVec,Matrix.mulVec_mulVec,hi',Matrix.one_mulVec,Matrix.one_mulVec] at hx
  exact hx

theorem plane_eight {r : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut)
    (he : coefficientExact u v w) (e : Fin 2 → VecIn) (hinj : Function.Injective (combine e)) :
    8≤count u e := by
  have hz : combine e (0 : Fin 2 → F3)=0 := by
    funext i
    simp only [combine,Pi.zero_apply,zero_mul,Finset.sum_const_zero]
  have hnonzero : ∀ k : Fin 4,combine e (directions k)≠0 := by
    intro k hk
    exact directions_nonzero k (hinj (hk.trans hz.symm))
  apply averaged_lower u e directionFamily 3 8 direction_activity (fun _ => 6)
  · intro k
    exact point_support u v w he _ (hnonzero k)
  · decide

theorem inverse_input_plane_eight {r : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut)
    (he : coefficientExact u v w) (e : Fin 2 → VecIn) (rows : Fin 2 → Fin 6)
    (inv : Matrix (Fin 2) (Fin 2) F3) (hi : inv*Matrix.of (fun i j : Fin 2 => e j (rows i))=1) :
    8≤count u e := plane_eight u v w he e (input_minor_injective e rows inv hi)

#print axioms direction_activity
#print axioms input_minor_injective
#print axioms plane_eight
#print axioms inverse_input_plane_eight
end
end TanukiP63.Support
