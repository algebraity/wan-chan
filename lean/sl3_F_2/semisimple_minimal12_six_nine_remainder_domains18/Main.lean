import sl3_F_2.semisimple_minimal12_six_nine_remainder_domains18.Checks

namespace Sl3Rank.Sl3.Sem12NineRemainderDomains
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12Active Sem12RemainderActual
open Sem12RemainderDomains
set_option maxHeartbeats 3500000

theorem nine_actual_full_spaces_pairwise_distinct (i : Fin 28) :
    Function.Injective (fun k : Fin 9 => spanL 8 (nineContexts i k).basis5) := by
  intro k l he
  change spanL 8 (nineContexts i k).basis5=spanL 8 (nineContexts i l).basis5 at he
  by_contra hne
  have hgt := nine_distinct i k l hne
  rw [rankRows_eq,spanL_append,he,sup_idem,← rankRows_eq,(nine_geometry i l).2] at hgt
  omega

/-- Each literal full domain is exactly the canonical D3 plus the full
actual point row image, and has dimension five. -/
theorem nine_actual_full_space_semantics (i : Fin 28) (k : Fin 9) :
    spanL 8 (nineContexts i k).basis5=
      actualImageSpace (semContexts i).x⊔
        Submodule.span F2 (Set.range (tau.contract1 (vec 8 (nineContexts i k).y)).row) ∧
    Module.finrank F2 (spanL 8 (nineContexts i k).basis5)=5 := by
  constructor
  · rw [← actual_context_image_eq,actual_point_row_space_encoded,← spanL_append]
    exact (spanL_eq_of_span_check _ _ (nine_geometry i k).1).symm
  · rw [← rankRows_eq]
    exact (nine_geometry i k).2

theorem actual_sem_point6_third_remainder_nine_cover_at_context
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (i : Fin 28) (hs : (semContexts i).x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 (semContexts i).x))=12)
    (hk : D.wt2 (vec 8 (semContexts i).x)=6) :
    ∃ k : Fin 9,
      Submodule.span F2 (Set.range fun t :
        ↥(selected D (semContexts i).x\pointActive D (semContexts i).x) => D.c t)=
          spanL 8 (nineContexts i k).basis5 ∧
      ∀ t,t∉selected D (semContexts i).x\pointActive D (semContexts i).x →
        D.a t ⬝ᵥ vec 8 (nineContexts i k).y=0 :=
  original_third_remainder_exact_nine_cover_at_context hr D hD i hs hl hk
    (nineContexts i) (nine_cover i) (nine_geometry i)

/-- The two original opposite full spans choose their nine domains
separately. Each chosen domain keeps the other family's original
outside/active annihilation relation at its own physical point. -/
theorem actual_sem_point6_both_original_full_nine_domain_cover
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    ∃ i : Fin 28,(semContexts i).x=x ∧ ∃ a c : Fin 9,
      Submodule.span F2 (Set.range fun t : ↥(selected D x\pointActive D x) => D.a t)=
        spanL 8 (nineContexts i a).basis5 ∧
      Submodule.span F2 (Set.range fun t : ↥(selected D x\pointActive D x) => D.c t)=
        spanL 8 (nineContexts i c).basis5 ∧
      (∀ t,t∉selected D x\pointActive D x → D.c t ⬝ᵥ vec 8 (nineContexts i a).y=0) ∧
      (∀ t,t∉selected D x\pointActive D x → D.a t ⬝ᵥ vec 8 (nineContexts i c).y=0) := by
  obtain ⟨i,hi⟩ := actual_sem_context_exists x hx hs
  have hsi : (semContexts i).x∉flagsL := by rwa [hi]
  have hli : subspaceLive D.b (radical tau (vec 8 (semContexts i).x))=12 := by rwa [hi]
  have hki : D.wt2 (vec 8 (semContexts i).x)=6 := by rwa [hi]
  obtain ⟨c,hc,hA⟩ := actual_sem_point6_third_remainder_nine_cover_at_context hr D hD i hsi hli hki
  let E := D.swap12.swap23.swap12
  have hE : E.eval=tau := by
    simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  obtain ⟨a,ha,hC⟩ := actual_sem_point6_third_remainder_nine_cover_at_context hr E hE i hsi hli hki
  change Submodule.span F2 (Set.range fun t :
    ↥(selected D (semContexts i).x\pointActive D (semContexts i).x) => D.a t)=_ at ha
  change ∀ t,t∉selected D (semContexts i).x\pointActive D (semContexts i).x →
    D.c t ⬝ᵥ vec 8 (nineContexts i a).y=0 at hC
  rw [hi] at ha hc hA hC
  exact ⟨i,hi,a,c,ha,hc,hC,hA⟩

end Sl3Rank.Sl3.Sem12NineRemainderDomains
#print axioms Sl3Rank.Sl3.Sem12NineRemainderDomains.nine_actual_full_spaces_pairwise_distinct
#print axioms Sl3Rank.Sl3.Sem12NineRemainderDomains.nine_actual_full_space_semantics
#print axioms Sl3Rank.Sl3.Sem12NineRemainderDomains.actual_sem_point6_third_remainder_nine_cover_at_context
#print axioms Sl3Rank.Sl3.Sem12NineRemainderDomains.actual_sem_point6_both_original_full_nine_domain_cover
