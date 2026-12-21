import sl3_F_2.flag_near5_double_ten_residual18.FrameLifts
import sl3_F_2.flag_near5_double_ten_residual18.PlaneCubes

namespace Sl3Rank.DoubleTen
open Matrix Finset
set_option maxHeartbeats 3600000
set_option maxRecDepth 100000

/-- Projected slice moments still vanish on the chosen actual restriction. -/
theorem restricted_moment_zero {ι n k : Type*} [Fintype ι] [Fintype n] [Fintype k]
    (A B : Matrix n ι F2) (L M : Matrix n n F2) (K : Matrix k n F2)
    (hA : A*Bᵀ=M) (hL : L*M=M) (hK : K*M*Kᵀ=0) :
    (K*(L*A))*(K*B)ᵀ=0 := by
  calc
    _ = K*(L*(A*Bᵀ))*Kᵀ := by simp only [Matrix.transpose_mul,Matrix.mul_assoc]
    _ = _ := by rw [hA,hL,hK]

/-- Apply the complete full affine preimage theorem, then cancel every
arbitrary common lift on a zero restricted slice. -/
theorem projected_cube_restrict {ι n k : Type*} [Fintype ι] [DecidableEq ι] [Fintype n] [Fintype k]
    (B : Matrix n ι F2) (hcard : Fintype.card ι=5) (hB : B.rank=4)
    (hone : B*ᵥ (fun _ => 1)=0) (A C : Matrix n ι F2) (M L : Matrix n n F2)
    (K : Matrix k n F2) (hA : A*Bᵀ=M) (hC : C*Bᵀ=M) (hL : L*M=M) (hK : K*M*Kᵀ=0)
    (i j l : k) :
    (∑ t,(K*A) i t*(K*B) j t*(K*C) l t)=
      ∑ t,(K*(L*A)) i t*(K*B) j t*(K*(L*A)) l t := by
  obtain ⟨alpha,gamma,ha,hc⟩ := projected_frame_lifts B hcard hB hone A C M L hA hC hL
  have haK (t : ι) (i : k) : (K*A) i t=(K*(L*A)) i t+(K*ᵥ alpha) i := by
    change (∑ v,K i v*A v t)=(∑ v,K i v*(L*A) v t)+∑ v,K i v*alpha v
    rw [← Finset.sum_add_distrib]
    apply sum_congr rfl
    intro v _
    rw [ha]
    ring
  have hcK (t : ι) (i : k) : (K*C) i t=(K*(L*A)) i t+(K*ᵥ gamma) i := by
    change (∑ v,K i v*C v t)=(∑ v,K i v*(L*A) v t)+∑ v,K i v*gamma v
    rw [← Finset.sum_add_distrib]
    apply sum_congr rfl
    intro v _
    rw [hc]
    ring
  have hbK (j : k) : ∑ t,(K*B) j t=0 := by
    have hh : (K*B)*ᵥ (fun _ => 1)=0 := by rw [← Matrix.mulVec_mulVec,hone,Matrix.mulVec_zero]
    have hv := congrFun hh j
    simpa only [Matrix.mulVec,dotProduct,mul_one,Pi.zero_apply] using hv
  have hpK (i j : k) : ∑ t,(K*(L*A)) i t*(K*B) j t=0 := by
    have hv := congrArg (fun N : Matrix k k F2 => N i j) (restricted_moment_zero A B L M K hA hL hK)
    exact hv
  exact lift_cube_elimination (fun t i => (K*A) i t) (fun t i => (K*B) i t)
    (fun t i => (K*C) i t) (fun t i => (K*(L*A)) i t)
    (K*ᵥ alpha) (K*ᵥ gamma) haK hcK hbK hpK i j l

end Sl3Rank.DoubleTen
#print axioms Sl3Rank.DoubleTen.projected_cube_restrict
