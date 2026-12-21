import sl3_F_2.flag_near5_line_block18.ActivePlane

namespace Sl3Rank.Sl3.FlagLine
open Matrix Finset Bits PC FlagFour AltThree
set_option maxHeartbeats 2600000
set_option maxRecDepth 100000

theorem active_line (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) (hw : 6≤D.wt2 (vec 8 1))
    (hline : (FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.a).rank≤1) :
    ∃ α : V3,α≠0 ∧
      (∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.a t=0 ∨ quotientRows*ᵥ D.a t=α) ∧
      (FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.a).rank=1 := by
  classical
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hlarge : 6≤D.swap12.wt1 (vec 8 FlagSix.canonicalFlag.x) := hw
  have hl := FlagSlack.high_active_live (by omega) FlagSix.canonicalFlag FlagSix.canonicalFlag_mem D.swap12 h12 hlarge
  have hpos : 0<(FlagSlack.activeLive (FlagSlack.rows FlagSix.canonicalFlag) D.a
      (FlagSlack.active D.swap12 (vec 8 1))).card := by
    have hh := hl.1
    change D.wt2 (vec 8 1)≤(FlagSlack.activeLive (FlagSlack.rows FlagSix.canonicalFlag) D.a
      (FlagSlack.active D.swap12 (vec 8 1))).card+4 at hh
    omega
  have hrank := FlagSlack.active_rank_positive (FlagSlack.rows FlagSix.canonicalFlag) D.a
    (FlagSlack.active D.swap12 (vec 8 1)) hpos
  obtain ⟨u,hu,hA⟩ := FlagSlack.common_line (FlagSlack.rows FlagSix.canonicalFlag) D.a
    (FlagSlack.active D.swap12 (vec 8 1)) hline hpos
  change (∀ t∈activeSlots D.b (vec 8 1),FlagSlack.rows FlagSix.canonicalFlag*ᵥ D.a t=0 ∨
    FlagSlack.rows FlagSix.canonicalFlag*ᵥ D.a t=u) at hA
  obtain ⟨q,hq⟩ := card_pos.1 hpos
  have hqS := (mem_filter.1 hq).1
  have hq0 := (mem_filter.1 hq).2
  have he := congrFun ((hA q hqS).resolve_left hq0) (0 : Fin 4)
  have hz := (FlagSix.K_zero_x D hD ha hc q hqS).1
  change vec 8 1 ⬝ᵥ D.a q=u 0 at he
  rw [dotProduct_comm,hz] at he
  have hu0 : u 0=0 := he.symm
  refine ⟨FlagSix.dropLine u,FlagSix.drop_nonzero u hu hu0,?_,?_⟩
  · intro t ht
    rcases hA t ht with hz | he
    · left;rw [← FlagSix.drop_rows,hz];rfl
    · right;rw [← FlagSix.drop_rows,he]
  · change 1≤(FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.a).rank at hrank
    omega

end Sl3Rank.Sl3.FlagLine
#print axioms Sl3Rank.Sl3.FlagLine.active_line
