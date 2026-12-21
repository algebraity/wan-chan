import sl3_F_2.semisimple_minimal12_point5_obstruction18.PencilChecks
import sl3_F_2.semisimple_minimal12_point5_obstruction18.SevenSurvivors

namespace Sl3Rank.Sl3.Sem12Point5
open Matrix Finset Bits PC Sem12Actual
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem actual_sem_contexts_cover : ∀ x : Fin 256,
    x.val∈rank4 → x.val∉flagsL → ∃ i : Fin 28,(semContexts i).x=x.val := by
  decide +kernel

/-- Actual full ordinary completions with twelve original B-live slots
cannot have B point weight five at any of the 28 physical SEM directions. -/
theorem actual_live12_own_point5_impossible_at_context {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (i : Fin 28)
    (hl : subspaceLive D.b (radical tau (vec 8 (semContexts i).x))=12)
    (hw : D.wt2 (vec 8 (semContexts i).x)=5) : False := by
  let x := (semContexts i).x
  have hc := sem_contexts_ready i
  have hx : x∈rank4 := hc.1.1
  have hrank : (tau.contract1 (vec 8 x)).rank=4 :=
    (rank_contract1_vec x).trans hc.1.2
  have hplane := (semContexts i).every_actual_avoiding_two_plane_lower8 hc
  have hE : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hnear := D.swap12.near_tight_slice (vec 8 x)
    (by rw [hE];exact tau_isSymm.contract1_symm _)
    (by change D.wt2 (vec 8 x)≤_;rw [hE,hrank,hw])
  rcases hnear with ha | hc0
  · apply actual_oriented_live12_point5_impossible hr D hD x hx hl hw
      (fun t ht w hwm => ha t ht w (by rw [hE];exact mem_radical.1 hwm))
    exact hplane
  · let E := D.swap12.swap23.swap12
    have hEE : E.eval=tau := by
      simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,
        tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
    apply actual_oriented_live12_point5_impossible hr E hEE x hx hl hw
      (fun t ht w hwm => hc0 t ht w (by rw [hE];exact mem_radical.1 hwm))
    exact hplane

theorem actual_sem_live12_own_point_ne_five {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) :
    D.wt2 (vec 8 x)≠5 := by
  have hb : ∀ y∈rank4,y<256 := by
    intro y hy
    exact of_decide_eq_true (List.all_eq_true.1
      (show rank4.all (fun y => decide (y<256))=true by decide) y hy)
  obtain ⟨i,hi⟩ := actual_sem_contexts_cover ⟨x,hb x hx⟩ hx hs
  intro hw
  apply actual_live12_own_point5_impossible_at_context hr D hD i
  · rwa [hi]
  · rwa [hi]

/-- This is a floor on original full-completion live support in the
point-five branch; the sharp intrinsic SEM restriction rank remains twelve. -/
theorem actual_sem_own_point5_live_ge_thirteen {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL) (hw : D.wt2 (vec 8 x)=5) :
    13≤subspaceLive D.b (radical tau (vec 8 x)) := by
  have hl := actual_rank4_live_ge_twelve D hD x hx
  have hn := actual_sem_live12_own_point_ne_five hr D hD x hx hs
  omega

theorem actual_sem_all_modes_point5_live_ge_thirteen {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL) :
    (D.wt1 (vec 8 x)=5 → 13≤subspaceLive D.a (radical tau (vec 8 x))) ∧
    (D.wt2 (vec 8 x)=5 → 13≤subspaceLive D.b (radical tau (vec 8 x))) ∧
    (D.wt3 (vec 8 x)=5 → 13≤subspaceLive D.c (radical tau (vec 8 x))) := by
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have h23 : D.swap23.eval=tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
  exact ⟨actual_sem_own_point5_live_ge_thirteen hr D.swap12 h12 x hx hs,
    actual_sem_own_point5_live_ge_thirteen hr D hD x hx hs,
    actual_sem_own_point5_live_ge_thirteen hr D.swap23 h23 x hx hs⟩

end Sl3Rank.Sl3.Sem12Point5
#print axioms Sl3Rank.Sl3.Sem12Point5.actual_sem_contexts_cover
#print axioms Sl3Rank.Sl3.Sem12Point5.actual_live12_own_point5_impossible_at_context
#print axioms Sl3Rank.Sl3.Sem12Point5.actual_sem_live12_own_point_ne_five
#print axioms Sl3Rank.Sl3.Sem12Point5.actual_sem_own_point5_live_ge_thirteen
#print axioms Sl3Rank.Sl3.Sem12Point5.actual_sem_all_modes_point5_live_ge_thirteen
