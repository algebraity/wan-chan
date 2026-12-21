import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18.Selection
import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18.ScopedConditional

namespace Sl3Rank.Sl3.P3H4Pencil
open Matrix Finset Bits
set_option maxHeartbeats 3000000

/-- Every full first factor in the recorded AH plane is annihilated by w. -/
theorem dot_zero_on_recorded_plane (i : Fin 144) (a : Fin 8 → F2)
    (ha : a∈Submodule.span F2 {vec 8 (contexts i).s0,vec 8 (contexts i).s1}) :
    a ⬝ᵥ vec 8 (contexts i).w=0 := by
  obtain ⟨hg,hb,hx0,hx1,hz0,hz1,hs0,hs1,hcoef⟩ := contexts_ready i
  induction ha using Submodule.span_induction with
  | mem a ha =>
      rcases Set.mem_insert_iff.1 ha with h | h
      · rw [h]
        exact hs0
      · rw [Set.mem_singleton_iff.1 h]
        exact hs1
  | zero => simp
  | add a b _ _ ha hb => simp only [add_dotProduct,ha,hb,zero_add]
  | smul c a _ ha => simp only [smul_dotProduct,ha,smul_zero]

/-- The obstruction stated solely on the original full factors. The actual
nine-term pencil is constructed inside the proof rather than supplied as
an external expression or a rank assumption. Context coverage and the
listed original-factor normal-form hypotheses remain the caller's task. -/
theorem original_slots_physical_context_impossible {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (i : Fin 144) (g : Fin 9 → Fin r) (hg : Function.Injective g)
    (hTx : ∀ t,t∉Set.range g → D.a t ⬝ᵥ vec 8 (contexts i).pencil.x=0)
    (hTy : ∀ t,t∉Set.range g → D.a t ⬝ᵥ vec 8 (contexts i).pencil.y=0)
    (hBx : ∃ t,D.b (g t) ⬝ᵥ vec 8 64≠0)
    (houtside : ∀ t,t∉Set.range g →
      D.a t∈Submodule.span F2 {vec 8 (contexts i).s0,vec 8 (contexts i).s1} ∨
      D.b t ⬝ᵥ vec 8 64=0)
    (houtsideCount : ((univ : Finset (Fin r)).filter fun t =>
      t∉Set.range g ∧ D.b t ⬝ᵥ vec 8 64=1).card≤3)
    (hactive : ∃ t,D.b t ⬝ᵥ vec 8 64=1 ∧ D.c t ⬝ᵥ vec 8 64=1) : False := by
  let E := D.selectedPencil g (vec 8 (contexts i).pencil.x) (vec 8 (contexts i).pencil.y)
  have hE : E.eval=pencilT (tau.contract1 (vec 8 (contexts i).pencil.x))
      (tau.contract1 (vec 8 (contexts i).pencil.y)) := by
    rw [Decomp.selectedPencil_eval D g hg _ _ hTx hTy,hD]
  have hw : ∀ t,t∉Set.range g → D.a t ⬝ᵥ vec 8 (contexts i).w=0 ∨
      D.b t ⬝ᵥ vec 8 64=0 := by
    intro t ht
    rcases houtside t ht with ha | hb
    · exact Or.inl (dot_zero_on_recorded_plane i (D.a t) ha)
    · exact Or.inr hb
  exact physical_context_original_factor_contradiction D hD i g hg E hE
    (fun _ => rfl) (fun _ => rfl) hBx hw houtsideCount hactive

end Sl3Rank.Sl3.P3H4Pencil
#print axioms Sl3Rank.Sl3.P3H4Pencil.dot_zero_on_recorded_plane
#print axioms Sl3Rank.Sl3.P3H4Pencil.original_slots_physical_context_impossible
