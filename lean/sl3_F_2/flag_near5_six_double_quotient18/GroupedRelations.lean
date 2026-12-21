import sl3_F_2.flag_near5_six_double_quotient18.P5Relations
import sl3_F_2.rankone_group_projection_F2.Sums

namespace Sl3Rank.AltThree.DoubleQuotient
open Matrix Finset FiveSpaces GroupProjection
set_option maxHeartbeats 2800000
set_option maxRecDepth 100000

def typeOrZero (m : Fin 7) : Option (Fin 6) → V9
  | none => 0
  | some g => typeVector m g

/-- Grouping the zero tensor retains zero-product slots. The six nonzero
product types have a single relation, so all six aggregate coefficients agree. -/
theorem all_group_coefficients_equal {r : ℕ} (m : Fin 7)
    (labels : Fin r → Option (Fin 6)) (v : Fin r → V3)
    (hz : ∀ i : Fin 9,∀ j : Fin 3,∑ t : Fin r,typeOrZero m (labels t) i*v t j=0) :
    ∃ h : V3,∀ g : Fin 6,groupSums labels v (some g)=h := by
  classical
  have hM := grouped_columns_mul_sums_eq_zero labels (typeOrZero m) v hz
  have hcoef (j : Fin 3) : ∑ g : Fin 6,(groupSums labels v (some g) j) • typeVector m g=0 := by
    funext i
    have he := congrFun (congrFun hM i) j
    change (∑ g : Option (Fin 6),typeOrZero m g i*groupSums labels v g j)=0 at he
    rw [Fintype.sum_option] at he
    simp only [typeOrZero,Pi.zero_apply,zero_mul,zero_add] at he
    calc
      _ = ∑ g : Fin 6,typeVector m g i*groupSums labels v (some g) j := by
        simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul]
        apply Finset.sum_congr rfl
        intro g _
        ring
      _ = 0 := he
  refine ⟨groupSums labels v (some 0),?_⟩
  intro g
  funext j
  exact all_six_relation m (fun g => groupSums labels v (some g) j) (hcoef j) g

end Sl3Rank.AltThree.DoubleQuotient
#print axioms Sl3Rank.AltThree.DoubleQuotient.all_group_coefficients_equal
