import sl3_F_2.semisimple_minimal12_six_remainder_domains18.Checks

namespace Sl3Rank.Sl3.Sem12RemainderDomains
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12Active Sem12RemainderActual
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem actual_sem_context_exists (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL) :
    ∃ i : Fin 28,(semContexts i).x=x := by
  have hb : ∀ y∈rank4,y<256 := by
    intro y hy
    exact of_decide_eq_true (List.all_eq_true.1
      (show rank4.all (fun y => decide (y<256))=true by decide) y hy)
  exact actual_sem_contexts_cover ⟨x,hb x hx⟩ hx hs

theorem actual_context_image_eq (i : Fin 28) :
    spanL 8 (imageContexts i).basis3=actualImageSpace (semContexts i).x :=
  context_space_eq_actual_image i (imageContexts i) (image_geometry i) (image_full i)

/-- The canonical full physical image has dimension three, without
referring to any decomposition, selected active line, or full lift. -/
theorem actual_sem_image_dimension_three (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL) :
    Module.finrank F2 (actualImageSpace x)=3 := by
  obtain ⟨i,hi⟩ := actual_sem_context_exists x hx hs
  rw [← hi,← actual_context_image_eq,← rankRows_eq]
  exact image_rank i

theorem actual_sem_image_common_kernel_on_radical (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL) :
    ∀ y∈radical tau (vec 8 x),
      (∀ d∈actualImageSpace x,d ⬝ᵥ y=0) → y=0 ∨ y=vec 8 x := by
  obtain ⟨i,hi⟩ := actual_sem_context_exists x hx hs
  rw [← hi,← actual_context_image_eq]
  exact context_common_kernel_on_radical i (imageContexts i) (image_common i)

theorem actual_sem_image_separates_other_radical_point
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (y : Fin 8 → F2) (hy : y∈radical tau (vec 8 x)) (hy0 : y≠0) (hyx : y≠vec 8 x) :
    ∃ d∈actualImageSpace x,d ⬝ᵥ y=1 := by
  classical
  by_contra hn
  have hall : ∀ d∈actualImageSpace x,d ⬝ᵥ y=0 := by
    intro d hd
    rcases F2.eq_zero_or_eq_one (d ⬝ᵥ y) with h | h
    · exact h
    · exact False.elim (hn ⟨d,hd,h⟩)
  exact (actual_sem_image_common_kernel_on_radical x hx hs y hy hall).elim hy0 hyx

theorem actual_sem_point6_third_remainder_contains_actual_image
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    actualImageSpace x≤Submodule.span F2
      (Set.range fun t : ↥(selected D x\pointActive D x) => D.c t) := by
  obtain ⟨i,hi⟩ := actual_sem_context_exists x hx hs
  have h := original_third_remainder_contains_context hr D hD i (by rwa [hi])
    (by rwa [hi]) (by rwa [hi]) (imageContexts i) (image_cover i) (image_geometry i)
  rw [actual_context_image_eq,hi] at h
  exact h

/-- Both full original six-slot remainder spans contain the same
canonical physical D3. Their original zero/repeated columns are retained. -/
theorem actual_sem_point6_both_remainder_spans_contain_actual_image
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    actualImageSpace x≤Submodule.span F2
      (Set.range fun t : ↥(selected D x\pointActive D x) => D.a t) ∧
    actualImageSpace x≤Submodule.span F2
      (Set.range fun t : ↥(selected D x\pointActive D x) => D.c t) := by
  have hc := actual_sem_point6_third_remainder_contains_actual_image hr D hD x hx hs hl hk
  let E := D.swap12.swap23.swap12
  have hE : E.eval=tau := by
    simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  have ha := actual_sem_point6_third_remainder_contains_actual_image hr E hE x hx hs hl hk
  exact ⟨ha,hc⟩

theorem actual_sem_point6_both_full_remainder_ranks_between_three_and_five
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    (3≤(remainderFull D D.a x).rank ∧ (remainderFull D D.a x).rank≤5) ∧
    (3≤(remainderFull D D.c x).rank ∧ (remainderFull D D.c x).rank≤5) := by
  obtain ⟨ha,hc⟩ := actual_sem_point6_both_remainder_spans_contain_actual_image hr D hD x hx hs hl hk
  obtain ⟨hua,huc⟩ := actual_sem_point6_both_remainder_full_matrix_ranks_le_five hr D hD x hx hs hl hk
  have hdim := actual_sem_image_dimension_three x hx hs
  have hla := Submodule.finrank_mono ha
  have hlc := Submodule.finrank_mono hc
  rw [hdim] at hla hlc
  rw [← remainderFull_rank_eq_span D D.a x] at hla
  rw [← remainderFull_rank_eq_span D D.c x] at hlc
  exact ⟨⟨hla,hua⟩,⟨hlc,huc⟩⟩

end Sl3Rank.Sl3.Sem12RemainderDomains
#print axioms Sl3Rank.Sl3.Sem12RemainderDomains.actual_sem_context_exists
#print axioms Sl3Rank.Sl3.Sem12RemainderDomains.actual_context_image_eq
#print axioms Sl3Rank.Sl3.Sem12RemainderDomains.actual_sem_image_dimension_three
#print axioms Sl3Rank.Sl3.Sem12RemainderDomains.actual_sem_image_common_kernel_on_radical
#print axioms Sl3Rank.Sl3.Sem12RemainderDomains.actual_sem_image_separates_other_radical_point
#print axioms Sl3Rank.Sl3.Sem12RemainderDomains.actual_sem_point6_third_remainder_contains_actual_image
#print axioms Sl3Rank.Sl3.Sem12RemainderDomains.actual_sem_point6_both_remainder_spans_contain_actual_image
#print axioms Sl3Rank.Sl3.Sem12RemainderDomains.actual_sem_point6_both_full_remainder_ranks_between_three_and_five
