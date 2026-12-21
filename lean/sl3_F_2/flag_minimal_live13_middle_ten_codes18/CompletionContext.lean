import sl3_F_2.flag_minimal_live13_middle_ten_codes18.SevenLines
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionInside
namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits

/-- Full actual completion data retained at a prescribed first-list case. -/
structure CompletionAt (j : Fin 64) where
  T : Decomp (Fin 8) (Fin 8) (Fin 8) 18
  actual : T.eval=tau
  live : subspaceLive T.b (radical tau (vec 8 1))=13
  E : Decomp (Fin 4) (Fin 7) (Fin 7) 13
  restriction : E.eval=tau.map R Q Q
  prescribed : ∀ t,E.a t=vec 4 (firstCodes j t).val
  liveSet : Finset (Fin 18)
  liveSet_eq : liveSet=selected T
  terms : Fin 13 ≃ liveSet
  originA : ∀ t,E.a t=R*ᵥ T.b (terms t)
  originB : ∀ t,E.b t=Q*ᵥ T.a (terms t)
  originC : ∀ t,E.c t=Q*ᵥ T.c (terms t)
  annihilate : ∀ t,T.a (terms t) ⬝ᵥ vec 8 1=0 ∧ T.c (terms t) ⬝ᵥ vec 8 1=0

theorem actual_completion_case
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 1))=13) :
    ∃ j : Fin 64,j∈([0,1,2,3,4,5,10,14,26,27] : List (Fin 64)) ∧ Nonempty (CompletionAt j) := by
  obtain ⟨j,hj,s,T,E,hmap,hT,hL,hE,hfirst,hsets,e,he⟩ := actual_ten_representatives D hD hl
  exact ⟨j,hj,⟨⟨T,hT,hL,E,hE,hfirst,selected D,hsets.symm,e,
    (fun t => (he t).1),(fun t => (he t).2.1),(fun t => (he t).2.2.1),
    (fun t => (he t).2.2.2)⟩⟩⟩

theorem CompletionAt.insideB_ge_six {j : Fin 64} (c : CompletionAt j) : 6≤c.E.wt2 (vec 7 1) :=
  canonical_opposite_inside_ge_six c.T c.actual c.live c.E c.liveSet c.liveSet_eq c.terms c.originB

theorem CompletionAt.insideC_ge_six {j : Fin 64} (c : CompletionAt j) : 6≤c.E.wt3 (vec 7 1) :=
  canonical_third_inside_ge_six c.T c.actual c.live c.E c.liveSet c.liveSet_eq c.terms c.originC
end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.actual_completion_case
#print axioms Sl3Rank.Sl3.FlagTenCodes.CompletionAt.insideB_ge_six
