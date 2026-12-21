import sl3_F_2.semisimple_minimal12_six_remainder_ranks18.Checks

namespace Sl3Rank.Sl3.Sem12RemainderActual
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12Active
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem actual_sem_physical_witness_cover (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL) :
    PhysicalWitnessCover x := by
  have hb : ∀ y∈rank4,y<256 := by
    intro y hy
    exact of_decide_eq_true (List.all_eq_true.1
      (show rank4.all (fun y => decide (y<256))=true by decide) y hy)
  obtain ⟨i,hi⟩ := actual_sem_contexts_cover ⟨x,hb x hx⟩ hx hs
  change (semContexts i).x=x at hi
  rw [← hi]
  exact physical_witness_cover_from_complete_checks i (actualTriples i)
    (actual_witness_cover i) (actual_witness_positive i)

theorem actual_sem_point6_third_remainder_full_span_le_five
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    Module.finrank F2 (Submodule.span F2 (Set.range fun t : ↥(selected D x\pointActive D x) => D.c t))≤5 :=
  actual_sem_point6_third_remainder_span_le_five_of_physical_witness_cover hr D hD x hx hs hl hk
    (actual_sem_physical_witness_cover x hx hs)

/-- Both full original six-slot remainder spans have dimension at most
five. All actual active covectors and arbitrary full lifts are covered. -/
theorem actual_sem_point6_both_remainder_full_spans_le_five
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    Module.finrank F2 (Submodule.span F2 (Set.range fun t : ↥(selected D x\pointActive D x) => D.a t))≤5 ∧
    Module.finrank F2 (Submodule.span F2 (Set.range fun t : ↥(selected D x\pointActive D x) => D.c t))≤5 := by
  have hc := actual_sem_point6_third_remainder_full_span_le_five hr D hD x hx hs hl hk
  let E := D.swap12.swap23.swap12
  have hE : E.eval=tau := by
    simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  have ha := actual_sem_point6_third_remainder_full_span_le_five hr E hE x hx hs hl hk
  exact ⟨ha,hc⟩

def remainderFull {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (f : Fin r → V) (x : ℕ) :
    Matrix (Fin 8) ↥(selected D x\pointActive D x) F2 := fun i t => f t i

theorem remainderFull_rank_eq_span {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (f : Fin r → V) (x : ℕ) :
    (remainderFull D f x).rank=
      Module.finrank F2 (Submodule.span F2 (Set.range fun t : ↥(selected D x\pointActive D x) => f t)) :=
  Matrix.rank_eq_finrank_span_cols (remainderFull D f x)

theorem actual_sem_point6_both_remainder_full_matrix_ranks_le_five
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    (remainderFull D D.a x).rank≤5 ∧ (remainderFull D D.c x).rank≤5 := by
  rw [remainderFull_rank_eq_span,remainderFull_rank_eq_span]
  exact actual_sem_point6_both_remainder_full_spans_le_five hr D hD x hx hs hl hk

end Sl3Rank.Sl3.Sem12RemainderActual
#print axioms Sl3Rank.Sl3.Sem12RemainderActual.actual_sem_physical_witness_cover
#print axioms Sl3Rank.Sl3.Sem12RemainderActual.actual_sem_point6_third_remainder_full_span_le_five
#print axioms Sl3Rank.Sl3.Sem12RemainderActual.actual_sem_point6_both_remainder_full_spans_le_five
#print axioms Sl3Rank.Sl3.Sem12RemainderActual.remainderFull_rank_eq_span
#print axioms Sl3Rank.Sl3.Sem12RemainderActual.actual_sem_point6_both_remainder_full_matrix_ranks_le_five
