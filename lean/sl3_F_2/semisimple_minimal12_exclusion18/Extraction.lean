import sl3_F_2.minimal_restriction_live18.Active
import Sl3Rank.LowerBound

namespace Sl3Rank.Sl3.Sem12Actual
open Matrix Finset Bits
set_option maxHeartbeats 2400000

noncomputable def selected {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (x : ℕ) : Finset (Fin r) := by
  classical
  exact univ.filter fun t => ¬∀ w∈radical tau (vec 8 x),D.b t ⬝ᵥ w=0

noncomputable def outside {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (x : ℕ) : Finset (Fin r) := by
  classical
  exact univ\selected D x

/-- The inherited true intrinsic restriction bound is twelve, and already
applies to the live count of every actual full ordinary completion. -/
theorem actual_rank4_live_ge_twelve {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) : 12≤subspaceLive D.b (radical tau (vec 8 x)) :=
  subspaceLive_ge tau_isSymm D hD _ (rrank_radical_ge_12 x hx)

/-- If the actual selected family has exactly twelve live slots, the
full original first and third factors at each such slot vanish at x. -/
theorem actual_live12_selected_opposites_point_zero {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hl : subspaceLive D.b (radical tau (vec 8 x))=12) :
    ∀ t∈selected D x,D.a t ⬝ᵥ vec 8 x=0 ∧ D.c t ⬝ᵥ vec 8 x=0 := by
  classical
  have hr := rrank_radical_ge_12 x hx
  have ha := minimal_live_active_vanish tau_isSymm D hD (vec 8 x)
    (radical tau (vec 8 x)) le_rfl hr hl
  let E := D.swap12.swap23.swap12
  have hE : E.eval=tau := by
    simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  have hc := minimal_live_active_vanish tau_isSymm E hE (vec 8 x)
    (radical tau (vec 8 x)) le_rfl hr (by exact hl)
  intro t ht
  have hb : ¬∀ w∈radical tau (vec 8 x),D.b t ⬝ᵥ w=0 := (Finset.mem_filter.1 ht).2
  constructor
  · exact (F2.eq_zero_or_eq_one _).resolve_right (fun h1 => hb (ha t h1))
  · exact (F2.eq_zero_or_eq_one _).resolve_right (fun h1 => hb (hc t h1))

/-- Exact original twelve-selected/at-most-six-outside support count. All
original zero/repeated factors remain present in their original slots. -/
theorem actual_live12_original_partition {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (x : ℕ)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) :
    (selected D x).card=12 ∧ (outside D x).card=r-12 ∧ (outside D x).card≤6 ∧
    Disjoint (selected D x) (outside D x) ∧ selected D x∪outside D x=univ := by
  classical
  have hs : (selected D x).card=12 := hl
  have ho : (outside D x).card=r-12 := by
    simp only [outside,Finset.card_sdiff_of_subset (Finset.subset_univ _),Finset.card_univ,Fintype.card_fin,hs]
  have hle : 12≤r := by simpa only [hs,Fintype.card_fin] using Finset.card_le_univ (selected D x)
  refine ⟨hs,ho,by omega,?_,?_⟩
  · apply Finset.disjoint_left.2
    intro t ht ho
    exact (Finset.mem_sdiff.1 ho).2 ht
  · simp only [outside,Finset.union_sdiff_of_subset (Finset.subset_univ _)]

theorem outside_middle_vanishes {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (x : ℕ) :
    ∀ t∈outside D x,∀ w∈radical tau (vec 8 x),D.b t ⬝ᵥ w=0 := by
  classical
  intro t ht
  have hn := (Finset.mem_sdiff.1 ht).2
  simpa only [selected,Finset.mem_filter,Finset.mem_univ,true_and,not_not] using hn

/-- Construct the actual twelve-term one-mode restriction from exactly the
original selected slots. Full original first/third lifts and their point
zeros are retained; no replacement local algorithm is substituted. -/
theorem actual_selected_twelve_term_restriction {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hl : subspaceLive D.b (radical tau (vec 8 x))=12) :
    ∃ e : Fin 12 ≃ selected D x,
    ∃ E : Decomp (Fin 8) (Fin (Module.finrank F2 (radical tau (vec 8 x)))) (Fin 8) 12,
      E.eval=tau.map (1 : Matrix (Fin 8) (Fin 8) F2)
        (Tensor3.basisRows (radical tau (vec 8 x))) (1 : Matrix (Fin 8) (Fin 8) F2) ∧
      ∀ t,E.a t=D.a (e t) ∧
        E.b t=Tensor3.basisRows (radical tau (vec 8 x))*ᵥD.b (e t) ∧
        E.c t=D.c (e t) ∧ E.a t ⬝ᵥ vec 8 x=0 ∧ E.c t ⬝ᵥ vec 8 x=0 := by
  classical
  let J := selected D x
  let Q := Tensor3.basisRows (radical tau (vec 8 x))
  have hcard : J.card=12 := hl
  let e : Fin 12 ≃ J := (Equiv.cast (congrArg Fin hcard.symm)).trans J.equivFin.symm
  let E : Decomp (Fin 8) (Fin (Module.finrank F2 (radical tau (vec 8 x)))) (Fin 8) 12 :=
    ⟨fun t => D.a (e t),fun t => Q*ᵥD.b (e t),fun t => D.c (e t)⟩
  let F := D.map (1 : Matrix (Fin 8) (Fin 8) F2) Q (1 : Matrix (Fin 8) (Fin 8) F2)
  have hsum : E.eval=fun i j k => ∑ t∈J,D.a t i*(Q*ᵥD.b t) j*D.c t k := by
    funext i j k
    change (∑ t : Fin 12,D.a (e t) i*(Q*ᵥD.b (e t)) j*D.c (e t) k)=_
    rw [← Finset.sum_coe_sort J]
    exact Fintype.sum_equiv e _ _ (fun _ => rfl)
  have hvan : ∀ t,t∉J → Q*ᵥD.b t=0 := by
    intro t ht
    apply (basisRows_mulVec_zero_iff _ _).2
    simpa only [J,selected,Finset.mem_filter,Finset.mem_univ,true_and,not_not] using ht
  have hfull : E.eval=F.eval := by
    rw [hsum]
    funext i j k
    simp only [F,Decomp.eval,Decomp.map,Matrix.one_mulVec]
    apply Finset.sum_subset (Finset.subset_univ J)
    intro t ht hnot
    rw [hvan t hnot]
    simp
  have hact : E.eval=tau.map (1 : Matrix (Fin 8) (Fin 8) F2) Q
      (1 : Matrix (Fin 8) (Fin 8) F2) := by rw [hfull,Decomp.eval_map,hD]
  refine ⟨e,E,hact,?_⟩
  intro t
  have hp := actual_live12_selected_opposites_point_zero D hD x hx hl (e t) (e t).property
  exact ⟨rfl,rfl,rfl,hp.1,hp.2⟩

end Sl3Rank.Sl3.Sem12Actual
#print axioms Sl3Rank.Sl3.Sem12Actual.actual_rank4_live_ge_twelve
#print axioms Sl3Rank.Sl3.Sem12Actual.actual_live12_selected_opposites_point_zero
#print axioms Sl3Rank.Sl3.Sem12Actual.actual_live12_original_partition
#print axioms Sl3Rank.Sl3.Sem12Actual.outside_middle_vanishes

#print axioms Sl3Rank.Sl3.Sem12Actual.actual_selected_twelve_term_restriction
