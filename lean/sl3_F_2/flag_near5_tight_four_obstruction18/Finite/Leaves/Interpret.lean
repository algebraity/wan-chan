import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Leaves.Point
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Leaves.Kernel

namespace Sl3Rank.Sl3.FlagFour.Finite.Leaves
open Matrix Finset Bits Sl3Rank.AltThree
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

/-- The scalar certificate has its intended meaning for arbitrary actual
product factors. The paired-floor and zero-tensor hypotheses are explicit. -/
theorem certificate_impossible (p : Certificate) (ms : List ℕ) (hp : p.good ms)
    (a b c : Fin 9 → V3)
    (hprod : ∀ t,productVector (a t) (c t)=vec 9 (ms.getD t.val 0))
    (hnz : ∀ t,productVector (a t) (c t)≠0)
    (hAB : altSpace≤productSpan a b) (hBC : altSpace≤productSpan b c)
    (hz : ∀ i : Fin 9,∀ j : Fin 3,∑ t : Fin 9,productVector (a t) (c t) i*b t j=0)
    (ha : PairedFloors a) (hc : PairedFloors c) : False := by
  have hd (t : Fin 9) : a t=left ms t ∧ c t=right ms t :=
    GroupProjection.product_factors_unique (hnz t) ((hprod t).trans (hp.1.2 t).2.2.symm)
  have heA : a=left ms := funext fun t => (hd t).1
  have heC : c=right ms := funext fun t => (hd t).2
  subst a
  subst c
  cases p with
  | point p => exact point_impossible p ms hp.2 ha hc
  | kernel p =>
    apply kernel_impossible p ms hp.2 b _ hAB hBC
    intro i j
    calc
      _ = ∑ t : Fin 9,productVector (left ms t) (right ms t) i*b t j := by
        apply sum_congr rfl
        intro t _
        rw [(hp.1.2 t).2.2]
      _ = 0 := hz i j

end Sl3Rank.Sl3.FlagFour.Finite.Leaves
#print axioms Sl3Rank.Sl3.FlagFour.Finite.Leaves.certificate_impossible
