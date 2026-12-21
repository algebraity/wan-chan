import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18.Contexts

namespace Sl3Rank.Sl3.P3H4Pencil
open Matrix Finset Bits
set_option maxHeartbeats 3000000

/-- Zero evaluation of every original full column extends to its span. -/
theorem dot_zero_of_mem_column_span {m : ℕ} (B : Fin m → Fin 8 → F2)
    (a x : Fin 8 → F2) (ha : a∈Submodule.span F2 (Set.range B))
    (hB : ∀ u,B u ⬝ᵥ x=0) : a ⬝ᵥ x=0 := by
  induction ha using Submodule.span_induction with
  | mem a ha => obtain ⟨u,rfl⟩ := ha;exact hB u
  | zero => simp
  | add a b _ _ ha hb => simp only [add_dotProduct,ha,hb,zero_add]
  | smul c a _ ha => simp only [smul_dotProduct,ha,smul_zero]

/-- The actual positive coefficient supplies an annihilator covector q
whose value at x is one. Thus full span(B_G) containing Ann(v) forces the
original selected middle word B_G(x) to be nonzero. -/
theorem original_G_word_nonzero_of_annihilator_span {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (i : Fin 144) (g : Fin 9 → Fin r)
    (hspan : ∀ a : Fin 8 → F2,a ⬝ᵥ vec 8 (contexts i).v=0 →
      a∈Submodule.span F2 (Set.range fun u => D.b (g u))) :
    ∃ u,D.b (g u) ⬝ᵥ vec 8 64≠0 := by
  obtain ⟨hg,hb,hx0,hx1,hz0,hz1,hs0,hs1,hcoef⟩ := contexts_ready i
  let q := tau.contract1 (vec 8 (contexts i).w)*ᵥvec 8 (contexts i).v
  have hqv : q ⬝ᵥ vec 8 (contexts i).v=0 := by
    rw [dotProduct_comm]
    change tau.form (vec 8 (contexts i).w) (vec 8 (contexts i).v) (vec 8 (contexts i).v)=0
    rw [tau_isSymm.form_swap12,tau_isSymm.form_swap23]
    exact tau_alt _ _
  have hqx : q ⬝ᵥ vec 8 64=1 := by
    rw [dotProduct_comm]
    exact hcoef
  have hqspan := hspan q hqv
  by_contra hn
  push Not at hn
  have hzero := dot_zero_of_mem_column_span (fun u => D.b (g u)) q (vec 8 64) hqspan hn
  exact zero_ne_one (hzero.symm.trans hqx)

end Sl3Rank.Sl3.P3H4Pencil
#print axioms Sl3Rank.Sl3.P3H4Pencil.dot_zero_of_mem_column_span
#print axioms Sl3Rank.Sl3.P3H4Pencil.original_G_word_nonzero_of_annihilator_span
