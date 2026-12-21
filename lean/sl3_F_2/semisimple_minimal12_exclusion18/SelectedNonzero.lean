import sl3_F_2.semisimple_minimal12_exclusion18.Extraction

namespace Sl3Rank.Decomp
open Matrix Finset
set_option maxHeartbeats 1800000

/-- Zero individual factors are excluded as a consequence of ordinary
minimality, by deleting that original slot. -/
theorem ordinary_minimal_all_factors_ne_zero
    {ι₁ ι₂ ι₃ : Type*} [Fintype ι₁] [Fintype ι₂] [Fintype ι₃] {r : ℕ}
    (E : Decomp ι₁ ι₂ ι₃ r) (hmin : r≤E.eval.rank) (t : Fin r) :
    E.a t≠0 ∧ E.b t≠0 ∧ E.c t≠0 := by
  classical
  have hn : ¬(E.a t=0 ∨ E.b t=0 ∨ E.c t=0) := by
    intro hz
    let S := (univ : Finset (Fin r)).erase t
    have hvan : ∀ i∉S,E.a i=0 ∨ E.b i=0 ∨ E.c i=0 := by
      intro i hi
      have he : i=t := by simpa only [S,Finset.mem_erase,Finset.mem_univ,and_true,not_ne_iff] using hi
      subst i
      exact hz
    have hh := Tensor3.rank_le_of_hasRankLE (Tensor3.hasRankLE_of_vanish E S hvan)
    have hc : S.card=r-1 := by
      rw [Finset.card_erase_of_mem (mem_univ t),Finset.card_univ,Fintype.card_fin]
    rw [hc] at hh
    have hp := t.isLt
    omega
  tauto

end Sl3Rank.Decomp

namespace Sl3Rank.Sl3.Sem12Actual
open Matrix Finset Bits
set_option maxHeartbeats 1800000

/-- Every original selected full factor is nonzero, proved from the
actual twelve-term restriction rather than postulated as an ansatz. -/
theorem actual_live12_original_selected_full_factors_ne_zero {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hl : subspaceLive D.b (radical tau (vec 8 x))=12) :
    ∀ i∈selected D x,D.a i≠0 ∧ D.b i≠0 ∧ D.c i≠0 := by
  classical
  obtain ⟨e,E,hE,hterms⟩ := actual_selected_twelve_term_restriction D hD x hx hl
  have hmin : 12≤E.eval.rank := by
    rw [hE,rrank_snd_eq,tau_isSymm.rrank_eq_12]
    exact rrank_radical_ge_12 x hx
  intro i hi
  obtain ⟨t,ht⟩ := e.surjective ⟨i,hi⟩
  have he : (e t : Fin r)=i := congrArg Subtype.val ht
  have hn := E.ordinary_minimal_all_factors_ne_zero hmin t
  have ha : E.a t=D.a i := by rw [(hterms t).1,he]
  have hc : E.c t=D.c i := by rw [(hterms t).2.2.1,he]
  refine ⟨fun hz => hn.1 (ha.trans hz),?_,fun hz => hn.2.2 (hc.trans hz)⟩
  intro hz
  apply hn.2.1
  rw [(hterms t).2.1,he,hz,Matrix.mulVec_zero]

end Sl3Rank.Sl3.Sem12Actual
#print axioms Sl3Rank.Decomp.ordinary_minimal_all_factors_ne_zero
#print axioms Sl3Rank.Sl3.Sem12Actual.actual_live12_original_selected_full_factors_ne_zero
