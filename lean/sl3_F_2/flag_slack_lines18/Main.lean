import sl3_F_2.flag_slack_lines18.Parity

namespace Sl3Rank.Sl3.FlagSlack
open Matrix Finset Bits MinimalLive
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

/-- The actual common-line witness, both support floors and even intersection
needed by the guarded weight-six packet. No factor minimality is assumed. -/
theorem six_line_witnesses {r : ℕ} (hr : r≤18) (p : FlagRec) (hp : p∈flagRecords)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) (hw : D.wt1 (vec 8 p.x)=6) :
    ∃ u v : Fin 4 → F2,u≠0 ∧ v≠0 ∧
      (∀ t∈active D (vec 8 p.x),rows p*ᵥ D.b t=0 ∨ rows p*ᵥ D.b t=u) ∧
      (∀ t∈active D (vec 8 p.x),rows p*ᵥ D.c t=0 ∨ rows p*ᵥ D.c t=v) ∧
      2≤(activeLive (rows p) D.b (active D (vec 8 p.x))).card ∧
      2≤(activeLive (rows p) D.c (active D (vec 8 p.x))).card ∧
      ∑ t∈active D (vec 8 p.x),scalar (rows p) D.b t*scalar (rows p) D.c t=0 := by
  obtain ⟨u,v,hu,hv,hB,hC,hbs,hcs⟩ := six_common_lines hr p hp D hD hw
  exact ⟨u,v,hu,hv,hB,hC,hbs,hcs,scalar_parity (rows p) D.b D.c (active D (vec 8 p.x))
    u v hu hv hB hC (active_outer_zero p hp D hD)⟩

/-- Coordinate masks cover every actual nonzero radical line in the frozen
four-row basis, with no change of the physical input coordinates. -/
theorem six_line_masks {r : ℕ} (hr : r≤18) (p : FlagRec) (hp : p∈flagRecords)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) (hw : D.wt1 (vec 8 p.x)=6) :
    ∃ u v : ℕ,0<u ∧ u<16 ∧ 0<v ∧ v<16 ∧
      (∀ t∈active D (vec 8 p.x),rows p*ᵥ D.b t=0 ∨ rows p*ᵥ D.b t=vec 4 u) ∧
      (∀ t∈active D (vec 8 p.x),rows p*ᵥ D.c t=0 ∨ rows p*ᵥ D.c t=vec 4 v) ∧
      2≤(activeLive (rows p) D.b (active D (vec 8 p.x))).card ∧
      2≤(activeLive (rows p) D.c (active D (vec 8 p.x))).card ∧
      ∑ t∈active D (vec 8 p.x),scalar (rows p) D.b t*scalar (rows p) D.c t=0 := by
  obtain ⟨u,v,hu,hv,hB,hC,hbs,hcs,heven⟩ := six_line_witnesses hr p hp D hD hw
  obtain ⟨um,hum,rfl⟩ := Sl3.exists_vec 4 u
  obtain ⟨vm,hvm,rfl⟩ := Sl3.exists_vec 4 v
  have hu0 : 0<um := by
    by_contra hn
    have hz : um=0 := by omega
    exact hu (hz ▸ vec_zero 4)
  have hv0 : 0<vm := by
    by_contra hn
    have hz : vm=0 := by omega
    exact hv (hz ▸ vec_zero 4)
  exact ⟨um,vm,hu0,hum,hv0,hvm,hB,hC,hbs,hcs,heven⟩

end Sl3Rank.Sl3.FlagSlack
#print axioms Sl3Rank.Sl3.FlagSlack.six_line_witnesses
#print axioms Sl3Rank.Sl3.FlagSlack.six_line_masks
