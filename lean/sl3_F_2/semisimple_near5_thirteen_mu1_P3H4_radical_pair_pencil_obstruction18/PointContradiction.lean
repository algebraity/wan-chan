import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18.ActualPencil
import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18.FullCoefficient
import Sl3Rank.Finite

namespace Sl3Rank.Sl3.P3H4Pencil
open Matrix Finset Bits

/-- A point of second weight at most four cannot have an original term
whose middle and third factors both evaluate to one there. -/
theorem active_diagonal_impossible_of_second_weight_le_four {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : Fin 8 → F2) (hx : x≠0) (hwt : D.wt2 x≤4)
    (hactive : ∃ t,D.b t ⬝ᵥ x=1 ∧ D.c t ⬝ᵥ x=1) : False := by
  have hs : D.swap12.eval=tau := by
    rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hm : D.swap12.eval.contract1 x=tau.contract1 x := by rw [hs]
  have hf := rank_contract_ge_four x hx
  have hw : D.swap12.wt1 x≤(D.swap12.eval.contract1 x).rank := by
    change D.wt2 x≤_
    rw [hm]
    exact hwt.trans hf
  obtain ⟨t,hb,hc⟩ := hactive
  have hr : D.swap12.eval.contract1 x*ᵥx=0 := by
    rw [hm]
    exact mem_radical.1 (self_mem_radical tau_isSymm tau_alt x)
  have hv := D.swap12.tight_slice x (by rw [hm];exact tau_isSymm.contract1_symm x) hw t hb x hr
  exact zero_ne_one (hv.2.symm.trans hc)

end Sl3Rank.Sl3.P3H4Pencil
#print axioms Sl3Rank.Sl3.P3H4Pencil.active_diagonal_impossible_of_second_weight_le_four
