import sl3_F_2.flag_near5_line_block18.Normal
import sl3_F_2.flag_near5_line_block18.PlaneCover

namespace Sl3Rank.Sl3.FlagLine
open Matrix Finset Bits PC FlagFour AltThree
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

def dropMatrix : Matrix (Fin 3) (Fin 4) F2 := fun i j => if j.val=i.val+1 then 1 else 0

theorem dropMatrix_rows : dropMatrix*FlagSlack.rows FlagSix.canonicalFlag=quotientRows := by
  ext i j
  fin_cases i <;> fin_cases j <;> decide +kernel

theorem active_quotient_rank (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (f : Fin 18 → Fin 8 → F2) :
    Module.finrank F2 (Submodule.span F2 (Set.range fun t : activeSlots D.b (vec 8 1) => quotientRows*ᵥ f t))≤
      (FlagSlack.restriction FlagSix.canonicalFlag D.swap12 f).rank := by
  let S := activeSlots D.b (vec 8 1)
  have hq : quotientRows*columnMatrix S f=dropMatrix*(FlagSlack.rows FlagSix.canonicalFlag*columnMatrix S f) := by
    rw [← Matrix.mul_assoc,dropMatrix_rows]
  have hh := Matrix.rank_mul_le_right dropMatrix (FlagSlack.rows FlagSix.canonicalFlag*columnMatrix S f)
  rw [← hq,Matrix.rank_eq_finrank_span_cols] at hh
  exact hh

/-- A line in one active opposite family and the defect bound provide a
fixed two-dimensional plane for the other family's restrictions. -/
theorem active_line_plane (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=7) (hc : D.wt3 (vec 8 1)=5)
    (hline : (FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.a).rank=1) :
    ∃ α : V3,∃ r : Fin 7,α≠0 ∧
      (∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.a t=0 ∨ quotientRows*ᵥ D.a t=α) ∧
      (∀ t∈activeSlots D.b (vec 8 1),vec 3 (r.val+1) ⬝ᵥ (quotientRows*ᵥ D.c t)=0) := by
  classical
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hlarge : 6≤D.swap12.wt1 (vec 8 FlagSix.canonicalFlag.x) := by
    change 6≤D.wt2 (vec 8 1)
    omega
  have hl := FlagSlack.high_active_live (by omega) FlagSix.canonicalFlag FlagSix.canonicalFlag_mem D.swap12 h12 hlarge
  have hpos : 0<(FlagSlack.activeLive (FlagSlack.rows FlagSix.canonicalFlag) D.a
      (FlagSlack.active D.swap12 (vec 8 1))).card := by
    have hh := hl.1
    change D.wt2 (vec 8 1)≤(FlagSlack.activeLive (FlagSlack.rows FlagSix.canonicalFlag) D.a
      (FlagSlack.active D.swap12 (vec 8 1))).card+4 at hh
    omega
  obtain ⟨u,hu,hA⟩ := FlagSlack.common_line (FlagSlack.rows FlagSix.canonicalFlag) D.a
    (FlagSlack.active D.swap12 (vec 8 1)) (by exact_mod_cast hline.le) hpos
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
  let H := Submodule.span F2 (Set.range fun t : activeSlots D.b (vec 8 1) => quotientRows*ᵥ D.c t)
  have hd := FlagSlack.active_defect FlagSix.canonicalFlag FlagSix.canonicalFlag_mem D.swap12 h12
  have hCdim : Module.finrank F2 H≤2 := by
    have hh := active_quotient_rank D D.c
    change Module.finrank F2 H≤(FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.c).rank at hh
    change 4+(FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.a).rank+
      (FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.c).rank≤D.wt2 (vec 8 1) at hd
    rw [hline,hb] at hd
    change Module.finrank F2 H≤2
    omega
  obtain ⟨row,hrow,hker⟩ := GroupProjection.one_annihilating_row H hCdim
  let r : Fin 7 := ⟨row.val-1,by omega⟩
  have hroweq : r.val+1=row.val := by dsimp [r];omega
  refine ⟨FlagSix.dropLine u,r,FlagSix.drop_nonzero u hu hu0,?_,?_⟩
  · intro t ht
    rcases hA t ht with hz | he
    · left;rw [← FlagSix.drop_rows,hz];rfl
    · right;rw [← FlagSix.drop_rows,he]
  · intro t ht
    rw [hroweq]
    exact hker (Submodule.subset_span ⟨⟨t,ht⟩,rfl⟩)

end Sl3Rank.Sl3.FlagLine
#print axioms Sl3Rank.Sl3.FlagLine.active_line_plane
