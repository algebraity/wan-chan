import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18.Contexts
import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18.PointContradiction

namespace Sl3Rank.Sl3.P3H4Pencil
open Matrix Finset Bits
set_option maxHeartbeats 3000000

/-- Conditional original-factor form of the physical radical-pair pencil
obstruction. Every hypothesis about surviving slots, contributions outside
those slots, and original point counts is explicit. No projected marker
assignment replaces any original factor. -/
theorem physical_context_original_factor_contradiction {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (i : Fin 144) (g : Fin 9 → Fin r) (hg : Function.Injective g)
    (E : Decomp (Fin 2) (Fin 8) (Fin 8) 9)
    (hE : E.eval=pencilT (tau.contract1 (vec 8 (contexts i).pencil.x))
      (tau.contract1 (vec 8 (contexts i).pencil.y)))
    (hB : ∀ t,E.b t=D.b (g t)) (hC : ∀ t,E.c t=D.c (g t))
    (hBx : ∃ t,D.b (g t) ⬝ᵥ vec 8 64≠0)
    (houtside : ∀ t,t∉Set.range g →
      D.a t ⬝ᵥ vec 8 (contexts i).w=0 ∨ D.b t ⬝ᵥ vec 8 64=0)
    (houtsideCount : ((univ : Finset (Fin r)).filter fun t =>
      t∉Set.range g ∧ D.b t ⬝ᵥ vec 8 64=1).card≤3)
    (hactive : ∃ t,D.b t ⬝ᵥ vec 8 64=1 ∧ D.c t ⬝ᵥ vec 8 64=1) : False := by
  obtain ⟨hgeometry,hb,hx0,hx1,hz0,hz1,hs0,hs1,hcoef⟩ := contexts_ready i
  have hp : D.eval.form (vec 8 (contexts i).w) (vec 8 64)
      (vec 8 (contexts i).v)=1 := by rw [hD];exact hcoef
  obtain ⟨u,hu⟩ := D.selected_third_word_nonzero_of_full_coefficient g
    (vec 8 (contexts i).w) (vec 8 64) (vec 8 (contexts i).v) hp houtside
  have hCz : ∃ t,E.c t ⬝ᵥ vec 8 (contexts i).v≠0 := by
    refine ⟨u,?_⟩
    rw [hC]
    exact hu
  have hBxE : ∃ t,E.b t ⬝ᵥ vec 8 64≠0 := by
    obtain ⟨t,ht⟩ := hBx
    exact ⟨t,by rw [hB];exact ht⟩
  obtain ⟨k,hak,hbk,hck,hrest⟩ := context_pencil_two_radicals i E hE hBxE hCz
  have hwE : E.wt2 (vec 8 64)=1 :=
    E.wt2_eq_one_of_unique_slot (vec 8 64) k hbk (fun t ht => (hrest t ht).1)
  have hweight := D.wt2_le_selected_plus_outside E g hg hB (vec 8 64) 3 houtsideCount
  have hw : D.wt2 (vec 8 64)≤4 := by simpa only [hwE] using hweight
  exact active_diagonal_impossible_of_second_weight_le_four D hD (vec 8 64)
    (vec_ne_zero (by decide) (by decide)) hw hactive

end Sl3Rank.Sl3.P3H4Pencil
#print axioms Sl3Rank.Sl3.P3H4Pencil.physical_context_original_factor_contradiction
