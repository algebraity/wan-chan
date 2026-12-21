import sl3_F_2.flag_slack_lines18.Geometry

namespace Sl3Rank.Sl3.FlagSlack
open Matrix Finset Bits MinimalLive
set_option maxHeartbeats 2800000
set_option maxRecDepth 100000

noncomputable def active {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (x : Fin 8 → F2) : Finset (Fin r) := by
  classical
  exact univ.filter fun t => D.a t ⬝ᵥ x=1

noncomputable def restriction {r : ℕ} (p : FlagRec) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r)
    (f : Fin r → Fin 8 → F2) : Matrix (Fin 4) (active D (vec 8 p.x)) F2 :=
  rows p*columnMatrix (active D (vec 8 p.x)) f

theorem active_defect {r : ℕ} (p : FlagRec) (hp : p∈flagRecords)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) :
    4+(restriction p D D.b).rank+(restriction p D D.c).rank≤D.wt1 (vec 8 p.x) := by
  classical
  let S := active D (vec 8 p.x)
  have hM : (∑ t∈S,vecMulVec (D.b t) (D.c t))=tau.contract1 (vec 8 p.x) := by
    rw [← hD,Decomp.contract1_eval_active]
    rfl
  obtain ⟨hl,hr⟩ := rows_radical p hp
  have hdef := sum_radical_defect S D.b D.c (rows p) (by rwa [hM]) (by rwa [hM])
  have hf := p.facts (List.all_eq_true.1 flagRecords_ready p hp)
  have hx := flag_input_bounds p.x hf.1
  have hfloor : 4≤(tau.contract1 (vec 8 p.x)).rank :=
    rank_contract_ge_four _ (vec_ne_zero (by norm_num;omega) hx.2)
  rw [hM] at hdef
  change (tau.contract1 (vec 8 p.x)).rank+(restriction p D D.b).rank+
    (restriction p D D.c).rank≤D.wt1 (vec 8 p.x) at hdef
  omega

theorem high_active_live {r : ℕ} (hr : r≤18) (p : FlagRec) (hp : p∈flagRecords)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) (hw : 6≤D.wt1 (vec 8 p.x)) :
    D.wt1 (vec 8 p.x)≤(activeLive (rows p) D.b (active D (vec 8 p.x))).card+4 ∧
    D.wt1 (vec 8 p.x)≤(activeLive (rows p) D.c (active D (vec 8 p.x))).card+4 := by
  have hf := p.facts (List.all_eq_true.1 flagRecords_ready p hp)
  obtain ⟨hb,hc⟩ := flag_weight_ge_six_live_fourteen hr D hD p.x hf.1 hw
  rw [← rows_live_eq p hp] at hb hc
  exact ⟨active_live_lower hr (rows p) D.b (active D (vec 8 p.x)) hb,
    active_live_lower hr (rows p) D.c (active D (vec 8 p.x)) hc⟩

/-- Both active opposite restriction matrices are lines, with at least two
nonzero columns, for every actual weight-six FLAG slice. -/
theorem six_ranks_and_supports {r : ℕ} (hr : r≤18) (p : FlagRec) (hp : p∈flagRecords)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) (hw : D.wt1 (vec 8 p.x)=6) :
    (restriction p D D.b).rank=1 ∧ (restriction p D D.c).rank=1 ∧
    2≤(activeLive (rows p) D.b (active D (vec 8 p.x))).card ∧
    2≤(activeLive (rows p) D.c (active D (vec 8 p.x))).card := by
  have hl := high_active_live hr p hp D hD (by omega)
  have hbcard : 2≤(activeLive (rows p) D.b (active D (vec 8 p.x))).card := by omega
  have hccard : 2≤(activeLive (rows p) D.c (active D (vec 8 p.x))).card := by omega
  have hb := active_rank_positive (rows p) D.b (active D (vec 8 p.x)) (by omega)
  have hc := active_rank_positive (rows p) D.c (active D (vec 8 p.x)) (by omega)
  change 1≤(restriction p D D.b).rank at hb
  change 1≤(restriction p D D.c).rank at hc
  have hd := active_defect p hp D hD
  exact ⟨by omega,by omega,hbcard,hccard⟩

end Sl3Rank.Sl3.FlagSlack
#print axioms Sl3Rank.Sl3.FlagSlack.six_ranks_and_supports
