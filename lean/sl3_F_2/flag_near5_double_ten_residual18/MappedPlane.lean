import sl3_F_2.flag_near5_double_ten_residual18.PlaneCubes
import sl3_F_2.flag_near5_double_ten_residual18.CanonicalGeometry

namespace Sl3Rank.DoubleTen
open Matrix Finset Bits
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000

/-- Generic change of coordinates of the entire finite frame cube. -/
theorem cube_map {ι : Type*} [Fintype ι] (a b : ι → V2) (G : Matrix (Fin 4) (Fin 2) F2)
    (i j k : Fin 4) :
    (cube2 a b).map G G G i j k=∑ t,(G*ᵥ a t) i*(G*ᵥ b t) j*(G*ᵥ a t) k := by
  classical
  let e := (Fintype.equivFin ι).symm
  let D : Decomp (Fin 2) (Fin 2) (Fin 2) (Fintype.card ι) := ⟨a∘e,b∘e,a∘e⟩
  have hD : D.eval=cube2 a b := by
    funext x y z
    exact Equiv.sum_comp e (fun t => a t x*b t y*a t z)
  calc
    _ = (D.map G G G).eval i j k := by rw [Decomp.eval_map,hD]
    _ = _ := Equiv.sum_comp e (fun t => (G*ᵥ a t) i*(G*ᵥ b t) j*(G*ᵥ a t) k)

def cubeForm (u : V2) : Tensor3 (Fin 2) (Fin 2) (Fin 2) :=
  fun i j k => if i=k then 0 else u j

def orientedSmall (m : Fin 3) (T : Tensor3 (Fin 2) (Fin 2) (Fin 2)) :
    Tensor3 (Fin 2) (Fin 2) (Fin 2) :=
  if m.val=0 then T else if m.val=1 then T.swap23 else T.swap12

def mappedSmall (m : Fin 3) (u : V2) : T4 :=
  (orientedSmall m (cubeForm u)).map (Sl3.FlagDoubleTen.embedding m)
    (Sl3.FlagDoubleTen.embedding m) (Sl3.FlagDoubleTen.embedding m)

def basisIndex (m : Fin 3) (j : Fin 2) : Fin 6 := ⟨2*m.val+j.val,by omega⟩

theorem mapped_plane_checked : ∀ (m : Fin 3) (u : Fin 4),mappedSmall m (vec 2 u.val)=
    fun i j k => vec 2 u.val 0*qTensor (basisIndex m 0) i j k+
      vec 2 u.val 1*qTensor (basisIndex m 1) i j k := by decide +kernel

theorem mapped_coefficients (m : Fin 3) (u : V2) : mappedSmall m u=
    fun i j k => u 0*qTensor (basisIndex m 0) i j k+u 1*qTensor (basisIndex m 1) i j k := by
  obtain ⟨n,hn,he⟩ := Sl3.exists_vec 2 u
  rw [← he]
  exact mapped_plane_checked m ⟨n,hn⟩

theorem cube2_form {ι : Type*} [Fintype ι] (a b : ι → V2)
    (h : ∀ i j,∑ t,a t i*b t j=0) : cube2 a b=cubeForm (cubeCoefficient a b) := by
  funext i j k
  exact cube2_coefficients a b h i j k

/-- Complete two-coefficient cover in each of the three physical K planes,
including the cyclic mode placements of the y and z frames. -/
theorem mapped_cube_coefficients {ι : Type*} [Fintype ι] (a b : ι → V2)
    (h : ∀ i j,∑ t,a t i*b t j=0) (m : Fin 3) :
    (orientedSmall m (cube2 a b)).map (Sl3.FlagDoubleTen.embedding m)
      (Sl3.FlagDoubleTen.embedding m) (Sl3.FlagDoubleTen.embedding m)=
      fun i j k => cubeCoefficient a b 0*qTensor (basisIndex m 0) i j k+
        cubeCoefficient a b 1*qTensor (basisIndex m 1) i j k := by
  rw [cube2_form a b h]
  exact mapped_coefficients m (cubeCoefficient a b)

end Sl3Rank.DoubleTen
#print axioms Sl3Rank.DoubleTen.mapped_cube_coefficients
