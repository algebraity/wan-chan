import sl3_F_2.flag_near5_cross_trigger18.Main

namespace Sl3Rank.DoubleTen
open Matrix Finset
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

/-- Equality after multiplication by a five-column rank-four frame means
that every row difference is constant across all five slots. -/
theorem uniform_difference {ι n : Type*} [Fintype ι] [DecidableEq ι] [Fintype n]
    (B : Matrix n ι F2) (hcard : Fintype.card ι=5) (hB : B.rank=4)
    (hone : B*ᵥ (fun _ => 1)=0) (A P : Matrix n ι F2) (h : A*Bᵀ=P*Bᵀ) :
    ∃ alpha : n → F2,∀ i t,A i t=P i t+alpha i := by
  classical
  letI : Nonempty ι := Fintype.card_pos_iff.1 (by rw [hcard];omega)
  have hzero : (A-P)*Bᵀ=0 := by rw [Matrix.sub_mul,h,sub_self]
  have hrow (i : n) : ∃ c : F2,∀ t,A i t-P i t=c := by
    apply Sl3.FlagFour.uniform_kernel B hcard hB hone
    funext j
    have hz := congrArg (fun M : Matrix n n F2 => M i j) hzero
    change (∑ t,(A i t-P i t)*B j t)=0 at hz
    change (∑ t,B j t*(A i t-P i t))=0
    simpa only [mul_comm] using hz
  choose alpha ha using hrow
  refine ⟨alpha,?_⟩
  intro i t
  have hh := sub_eq_iff_eq_add.1 (ha i t)
  simpa only [add_comm] using hh

/-- This is the complete affine lift description, not an image-space ansatz. -/
theorem projected_frame_lifts {ι n : Type*} [Fintype ι] [DecidableEq ι] [Fintype n]
    (B : Matrix n ι F2) (hcard : Fintype.card ι=5) (hB : B.rank=4)
    (hone : B*ᵥ (fun _ => 1)=0) (A C : Matrix n ι F2) (M L : Matrix n n F2)
    (hA : A*Bᵀ=M) (hC : C*Bᵀ=M) (hL : L*M=M) :
    ∃ alpha gamma : n → F2,
      (∀ i t,A i t=(L*A) i t+alpha i) ∧
      (∀ i t,C i t=(L*A) i t+gamma i) := by
  have hP : (L*A)*Bᵀ=M := by rw [Matrix.mul_assoc,hA,hL]
  obtain ⟨alpha,ha⟩ := uniform_difference B hcard hB hone A (L*A) (hA.trans hP.symm)
  obtain ⟨gamma,hc⟩ := uniform_difference B hcard hB hone C (L*A) (hC.trans hP.symm)
  exact ⟨alpha,gamma,ha,hc⟩

/-- On a restriction where the slice matrix is zero, all arbitrary common
full lifts cancel; only the projected-frame cube remains. -/
theorem lift_cube_elimination {ι n : Type*} [Fintype ι] [Fintype n]
    (a b c p : ι → n → F2) (alpha gamma : n → F2)
    (ha : ∀ t i,a t i=p t i+alpha i) (hc : ∀ t i,c t i=p t i+gamma i)
    (hb : ∀ j,∑ t,b t j=0) (hp : ∀ i j,∑ t,p t i*b t j=0)
    (i j k : n) : ∑ t,a t i*b t j*c t k=∑ t,p t i*b t j*p t k := by
  calc
    _ = (∑ t,p t i*b t j*p t k)+(∑ t,p t i*b t j)*gamma k+
        alpha i*(∑ t,p t k*b t j)+alpha i*(∑ t,b t j)*gamma k := by
      simp only [Finset.sum_mul,Finset.mul_sum,← Finset.sum_add_distrib]
      apply sum_congr rfl
      intro t _
      rw [ha,hc]
      ring
    _ = _ := by rw [hp,hp,hb];ring

end Sl3Rank.DoubleTen
#print axioms Sl3Rank.DoubleTen.projected_frame_lifts
#print axioms Sl3Rank.DoubleTen.lift_cube_elimination
