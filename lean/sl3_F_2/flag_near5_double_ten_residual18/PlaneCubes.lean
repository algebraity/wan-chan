import sl3_F_2.flag_near5_double_ten_residual18.Family

namespace Sl3Rank.DoubleTen
open Matrix Finset Bits
set_option maxHeartbeats 2800000
set_option maxRecDepth 100000

abbrev V2 := Fin 2 → F2

def cube2 {ι : Type*} [Fintype ι] (a b : ι → V2) : Tensor3 (Fin 2) (Fin 2) (Fin 2) :=
  fun i j k => ∑ t,a t i*b t j*a t k

def cubeCoefficient {ι : Type*} [Fintype ι] (a b : ι → V2) (j : Fin 2) : F2 :=
  ∑ t,a t 0*b t j*a t 1

theorem cube2_diagonal {ι : Type*} [Fintype ι] (a b : ι → V2)
    (h : ∀ i j,∑ t,a t i*b t j=0) (i j : Fin 2) : cube2 a b i j i=0 := by
  calc
    _ = ∑ t,(a t i*a t i)*b t j := by
      apply sum_congr rfl
      intro t _
      ring
    _ = _ := by simp_rw [F2.mul_self];exact h i j

theorem cube2_swap {ι : Type*} [Fintype ι] (a b : ι → V2) (j : Fin 2) :
    cube2 a b 1 j 0=cubeCoefficient a b j := by
  apply sum_congr rfl
  intro t _
  ring

/-- A binary projected frame cube has precisely two coefficient parameters.
The diagonal conclusion uses square=self, not an extension-field claim. -/
theorem cube2_coefficients {ι : Type*} [Fintype ι] (a b : ι → V2)
    (h : ∀ i j,∑ t,a t i*b t j=0) (i j k : Fin 2) :
    cube2 a b i j k=if i=k then 0 else cubeCoefficient a b j := by
  fin_cases i <;> fin_cases k
  · simpa using cube2_diagonal a b h 0 j
  · rfl
  · simpa using cube2_swap a b j
  · simpa using cube2_diagonal a b h 1 j

end Sl3Rank.DoubleTen
#print axioms Sl3Rank.DoubleTen.cube2_coefficients
