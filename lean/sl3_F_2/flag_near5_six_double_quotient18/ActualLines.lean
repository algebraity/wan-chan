import sl3_F_2.flag_near5_six_double_quotient18.ActualBlocks

namespace Sl3Rank.Sl3.FlagSix
open Matrix Finset Bits PC FlagFour MinimalLive
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

/-- Actual opposite K restrictions lie on two independent nonzero U lines.
No relation between these lines is assumed. -/
theorem canonical_lines (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=6) (hc : D.wt3 (vec 8 1)=5) :
    ∃ α γ : AltThree.V3,α≠0 ∧ γ≠0 ∧
      (∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.a t=0 ∨ quotientRows*ᵥ D.a t=α) ∧
      (∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.c t=0 ∨ quotientRows*ᵥ D.c t=γ) := by
  classical
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  obtain ⟨u,v,hu,hv,hA,hC,hbs,hcs⟩ := FlagSlack.six_common_lines (by omega)
    canonicalFlag canonicalFlag_mem D.swap12 h12 hb
  change (∀ t∈activeSlots D.b (vec 8 1),FlagSlack.rows canonicalFlag*ᵥ D.a t=0 ∨ FlagSlack.rows canonicalFlag*ᵥ D.a t=u) at hA
  change (∀ t∈activeSlots D.b (vec 8 1),FlagSlack.rows canonicalFlag*ᵥ D.c t=0 ∨ FlagSlack.rows canonicalFlag*ᵥ D.c t=v) at hC
  change 2≤(FlagSlack.activeLive (FlagSlack.rows canonicalFlag) D.a (FlagSlack.active D.swap12 (vec 8 1))).card at hbs
  change 2≤(FlagSlack.activeLive (FlagSlack.rows canonicalFlag) D.c (FlagSlack.active D.swap12 (vec 8 1))).card at hcs
  have hu0 : u 0=0 := by
    obtain ⟨q,hq⟩ := card_pos.1 (show 0<(FlagSlack.activeLive (FlagSlack.rows canonicalFlag) D.a
      (FlagSlack.active D.swap12 (vec 8 1))).card by omega)
    obtain ⟨hqS,hq0⟩ := mem_filter.1 hq
    have hqe := (hA q hqS).resolve_left hq0
    have hK : q∈activeSlots D.b (vec 8 1) := hqS
    have hz := (K_zero_x D hD ha hc q hK).1
    have he := congrFun hqe (0 : Fin 4)
    change vec 8 1 ⬝ᵥ D.a q=u 0 at he
    rw [dotProduct_comm,hz] at he
    exact he.symm
  have hv0 : v 0=0 := by
    obtain ⟨q,hq⟩ := card_pos.1 (show 0<(FlagSlack.activeLive (FlagSlack.rows canonicalFlag) D.c
      (FlagSlack.active D.swap12 (vec 8 1))).card by omega)
    obtain ⟨hqS,hq0⟩ := mem_filter.1 hq
    have hqe := (hC q hqS).resolve_left hq0
    have hK : q∈activeSlots D.b (vec 8 1) := hqS
    have hz := (K_zero_x D hD ha hc q hK).2
    have he := congrFun hqe (0 : Fin 4)
    change vec 8 1 ⬝ᵥ D.c q=v 0 at he
    rw [dotProduct_comm,hz] at he
    exact he.symm
  refine ⟨dropLine u,dropLine v,drop_nonzero u hu hu0,drop_nonzero v hv hv0,?_,?_⟩
  · intro t ht
    rcases hA t ht with hz | he
    · left
      rw [← drop_rows,hz]
      rfl
    · right
      rw [← drop_rows,he]
  · intro t ht
    rcases hC t ht with hz | he
    · left
      rw [← drop_rows,hz]
      rfl
    · right
      rw [← drop_rows,he]

end Sl3Rank.Sl3.FlagSix
#print axioms Sl3Rank.Sl3.FlagSix.canonical_lines
