import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18.OriginalSlots
import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18.HWords
import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18.GWord

namespace Sl3Rank.Sl3.P3H4Pencil
open Matrix Finset Bits
set_option maxHeartbeats 3000000

/-- Structural original-factor version of the G-only physical pencil
obstruction. Rank eight, nonzero G-word, outside active count and final
active-diagonal witness are all derived inside Lean. Coverage of these
structural hypotheses by every original normal form remains separate. -/
theorem structural_original_G_only_pencil_impossible {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (i : Fin 144) (g : Fin 9 → Fin r) (hg : Function.Injective g)
    (h : Fin 4 → Fin r) (hh : Function.Injective h)
    (hTx : ∀ t,t∉Set.range g → D.a t ⬝ᵥ vec 8 (contexts i).pencil.x=0)
    (hTy : ∀ t,t∉Set.range g → D.a t ⬝ᵥ vec 8 (contexts i).pencil.y=0)
    (houtside : ∀ t,t∉Set.range g →
      D.a t∈Submodule.span F2 {vec 8 (contexts i).s0,vec 8 (contexts i).s1} ∨
      D.b t ⬝ᵥ vec 8 64=0)
    (hGspan : ∀ a : Fin 8 → F2,a ⬝ᵥ vec 8 (contexts i).v=0 →
      a∈Submodule.span F2 (Set.range fun u => D.b (g u)))
    (hHC : ∀ u,D.c (h u) ⬝ᵥ vec 8 64=1)
    (hzero : ∀ t,t∉Set.range h → (D.b t ⬝ᵥ vec 8 64)*(D.c t ⬝ᵥ vec 8 64)=0)
    (hHsum : (∑ u,D.a (h u))≠0)
    (hHB : ∃ u,D.b (h u) ⬝ᵥ vec 8 64≠0)
    (hcover : ∀ t,t∉Set.range g → D.b t ⬝ᵥ vec 8 64=1 → t∈Set.range h) : False := by
  have hGB := original_G_word_nonzero_of_annihilator_span D i g hGspan
  obtain ⟨hcount,hactive⟩ := H_data_gives_outside_count_and_active D hD (vec 8 64)
    g h hh hHC hzero hHsum hHB hcover
  exact original_slots_physical_context_impossible D hD i g hg hTx hTy hGB houtside hcount hactive

end Sl3Rank.Sl3.P3H4Pencil
#print axioms Sl3Rank.Sl3.P3H4Pencil.structural_original_G_only_pencil_impossible
