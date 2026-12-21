import sl3_F_2.flag_near5_double_ten_residual18.RestrictFrame
import sl3_F_2.flag_near5_double_ten_residual18.MappedPlane

namespace Sl3Rank.Sl3.FlagDoubleTen
open Matrix Finset Bits PC FlagFour DoubleTen
set_option maxHeartbeats 5000000
set_option maxRecDepth 100000

noncomputable def frameCube (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (x : ℕ) : T4 :=
  fun i j k => ∑ t : activeSlots D.a (vec 8 x),
    (K*ᵥ D.a t) i*(K*ᵥ D.b t) j*(K*ᵥ D.c t) k

def orientedBig (m : Fin 3) (T : T4) : T4 :=
  if m.val=0 then T else if m.val=1 then T.swap23 else T.swap12

/-- Every full actual frame, including all arbitrary common lifts, contributes
only its two displayed coefficients after the actual K restriction. -/
theorem frame_cube_coefficients (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (m : Fin 3) (ha : D.wt1 (vec 8 (point m))=5) (hc : D.wt3 (vec 8 (point m))=5) :
    ∃ u : V2,orientedBig m (frameCube D (point m))=
      fun i j k => u 0*qTensor (basisIndex m 0) i j k+u 1*qTensor (basisIndex m 1) i j k := by
  classical
  let I := activeSlots D.a (vec 8 (point m))
  let A := colMat (fun t : I => D.a t)
  let B := colMat (fun t : I => D.b t)
  let C := colMat (fun t : I => D.c t)
  let M := tau.contract1 (vec 8 (point m))
  let L := projection m
  let G := embedding m
  let S := selector m
  let P := K*(L*A)
  let Q := K*B
  obtain ⟨hcard,hB,hone,hBC,hAB,hann⟩ := frame_facts D hD (point m) (point_flag_checked m) ha hc
  have hCB : C*Bᵀ=M := by
    have hh := congrArg Matrix.transpose hBC
    rw [Matrix.transpose_mul,Matrix.transpose_transpose,tau_isSymm.contract1_symm] at hh
    exact hh
  have hL : L*M=M := (geometry_checked m).1
  have hK : K*M*Kᵀ=0 := (geometry_checked m).2.1
  have hOriginal : frameCube D (point m)=fun i j k => ∑ t : I,P i t*Q j t*P k t := by
    funext i j k
    exact projected_cube_restrict B hcard hB hone A C M L K hAB hCB hL hK i j k
  have hPplane : P=G*(S*P) := by
    have hh := congrArg (fun V : Matrix (Fin 4) (Fin 8) F2 => V*A) (geometry_checked m).2.2.1
    simpa only [Matrix.mul_assoc] using hh
  have hRB : radicalBasis m*B=0 := by
    ext i t
    change radicalBasis m i ⬝ᵥ D.b t=0
    rw [dotProduct_comm]
    exact hann t _ (mem_radical.2 (radical_mem_checked m i))
  have hQplane : Q=G*(S*Q) := by
    have hh := congrArg (fun V : Matrix (Fin 4) (Fin 8) F2 => V*B) (geometry_checked m).2.2.2
    simpa only [Matrix.add_mul,Matrix.mul_assoc,hRB,Matrix.mul_zero,add_zero] using hh
  let a : I → V2 := fun t i => (S*P) i t
  let b : I → V2 := fun t i => (S*Q) i t
  have hPQ : P*Qᵀ=0 := restricted_moment_zero A B L M K hAB hL hK
  have hSmall : (S*P)*(S*Q)ᵀ=0 := by
    calc
      _ = S*(P*Qᵀ)*Sᵀ := by simp only [Matrix.transpose_mul,Matrix.mul_assoc]
      _ = _ := by rw [hPQ,Matrix.mul_zero,Matrix.zero_mul]
  have hmom (i j : Fin 2) : ∑ t : I,a t i*b t j=0 := by
    exact congrArg (fun V : Matrix (Fin 2) (Fin 2) F2 => V i j) hSmall
  have hPvalue (i : Fin 4) (t : I) : P i t=(G*ᵥ a t) i := by
    exact congrArg (fun V : Matrix (Fin 4) I F2 => V i t) hPplane
  have hQvalue (i : Fin 4) (t : I) : Q i t=(G*ᵥ b t) i := by
    exact congrArg (fun V : Matrix (Fin 4) I F2 => V i t) hQplane
  have hCube : frameCube D (point m)=(cube2 a b).map G G G := by
    rw [hOriginal]
    funext i j k
    rw [cube_map]
    apply sum_congr rfl
    intro t _
    rw [hPvalue,hQvalue,hPvalue]
  refine ⟨cubeCoefficient a b,?_⟩
  have hOrient : orientedBig m ((cube2 a b).map G G G)=
      (orientedSmall m (cube2 a b)).map G G G := by
    fin_cases m <;> simp [orientedBig,orientedSmall,← Tensor3.map_swap12,← Tensor3.map_swap23]
  rw [hCube,hOrient]
  exact mapped_cube_coefficients a b hmom m

end Sl3Rank.Sl3.FlagDoubleTen
#print axioms Sl3Rank.Sl3.FlagDoubleTen.frame_cube_coefficients
