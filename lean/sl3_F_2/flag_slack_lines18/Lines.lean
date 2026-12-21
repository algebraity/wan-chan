import sl3_F_2.flag_slack_lines18.Ranks

namespace Sl3Rank.Sl3.FlagSlack
open Matrix Finset Bits MinimalLive
set_option maxHeartbeats 2600000
set_option maxRecDepth 100000

/-- Every nonzero binary rank-one active restriction has one common line. -/
theorem common_line {r : ℕ} (L : Matrix (Fin 4) (Fin 8) F2) (f : Fin r → Fin 8 → F2)
    (S : Finset (Fin r)) (hrank : (L*columnMatrix S f).rank≤1)
    (hpos : 0<(activeLive L f S).card) :
    ∃ u : Fin 4 → F2,u≠0 ∧ ∀ t∈S,L*ᵥ f t=0 ∨ L*ᵥ f t=u := by
  classical
  obtain ⟨q,hq⟩ := Finset.card_pos.1 hpos
  have hqS : q∈S := (mem_filter.1 hq).1
  have hq0 : L*ᵥ f q≠0 := (mem_filter.1 hq).2
  refine ⟨L*ᵥ f q,hq0,?_⟩
  intro t ht
  by_cases hz : L*ᵥ f t=0
  · exact Or.inl hz
  · exact Or.inr (binary_rank_one_columns_equal_general (L*columnMatrix S f) hrank
      (⟨t,ht⟩ : S) (⟨q,hqS⟩ : S) hz hq0)

/-- At a genuine six-weight FLAG slice the two opposite line choices exist
independently, without normalizing the given radical coordinates. -/
theorem six_common_lines {r : ℕ} (hr : r≤18) (p : FlagRec) (hp : p∈flagRecords)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) (hw : D.wt1 (vec 8 p.x)=6) :
    ∃ u v : Fin 4 → F2,u≠0 ∧ v≠0 ∧
      (∀ t∈active D (vec 8 p.x),rows p*ᵥ D.b t=0 ∨ rows p*ᵥ D.b t=u) ∧
      (∀ t∈active D (vec 8 p.x),rows p*ᵥ D.c t=0 ∨ rows p*ᵥ D.c t=v) ∧
      2≤(activeLive (rows p) D.b (active D (vec 8 p.x))).card ∧
      2≤(activeLive (rows p) D.c (active D (vec 8 p.x))).card := by
  obtain ⟨hb,hc,hbs,hcs⟩ := six_ranks_and_supports hr p hp D hD hw
  obtain ⟨u,hu,hB⟩ := common_line (rows p) D.b (active D (vec 8 p.x)) (by change (restriction p D D.b).rank≤1;omega) (by omega)
  obtain ⟨v,hv,hC⟩ := common_line (rows p) D.c (active D (vec 8 p.x)) (by change (restriction p D D.c).rank≤1;omega) (by omega)
  exact ⟨u,v,hu,hv,hB,hC,hbs,hcs⟩

/-- At weight seven at least one opposite restriction is a line, with at
least three active nonzero restrictions in each opposite family. -/
theorem seven_ranks_and_supports {r : ℕ} (hr : r≤18) (p : FlagRec) (hp : p∈flagRecords)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) (hw : D.wt1 (vec 8 p.x)=7) :
    ((restriction p D D.b).rank=1 ∨ (restriction p D D.c).rank=1) ∧
    3≤(activeLive (rows p) D.b (active D (vec 8 p.x))).card ∧
    3≤(activeLive (rows p) D.c (active D (vec 8 p.x))).card := by
  have hl := high_active_live hr p hp D hD (by omega)
  have hbcard : 3≤(activeLive (rows p) D.b (active D (vec 8 p.x))).card := by omega
  have hccard : 3≤(activeLive (rows p) D.c (active D (vec 8 p.x))).card := by omega
  have hb := active_rank_positive (rows p) D.b (active D (vec 8 p.x)) (by omega)
  have hc := active_rank_positive (rows p) D.c (active D (vec 8 p.x)) (by omega)
  change 1≤(restriction p D D.b).rank at hb
  change 1≤(restriction p D D.c).rank at hc
  have hd := active_defect p hp D hD
  exact ⟨by omega,hbcard,hccard⟩

end Sl3Rank.Sl3.FlagSlack
#print axioms Sl3Rank.Sl3.FlagSlack.six_common_lines
#print axioms Sl3Rank.Sl3.FlagSlack.seven_ranks_and_supports
