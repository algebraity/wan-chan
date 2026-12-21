import sl3_F_2.flag_six_common_lines_capacity18.CNF

namespace Sl3Rank.Sat.FlagSixCommonLinesCapacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive PC
set_option maxHeartbeats 2200000
set_option maxRecDepth 100000
attribute [local irreducible] Inv
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

def PointSpec (m : Fin 3) (p : FlagRec) (r : PointRow) (s : St) : Prop :=
  List.Forall₂ (fun t z => Holds ENV s z (TC.dotv (P := shape18) D t m.val p.x)) (List.range 18) r.active ∧
  Holds ENV s r.low5 (decide (rawWeight D m p.x≤5)) ∧
  Holds ENV s r.high7 (decide (7≤rawWeight D m p.x))

theorem PointSpec.ext {m : Fin 3} {p : FlagRec} {r : PointRow} {s s' : St}
    (h : PointSpec D ch m p r s) (he : Ext s s') : PointSpec D ch m p r s' :=
  ⟨h.1.imp (fun _ _ h => h.ext he),Holds.ext h.2.1 he,Holds.ext h.2.2 he⟩

theorem pointCircuit_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s)
    (m : Fin 3) (p : FlagRec) (hp : p∈flagRecords) :
    Inv ENV (pointCircuit m.val p s).2 ∧ Ext s (pointCircuit m.val p s).2 ∧
      PointSpec D ch m p (pointCircuit m.val p s).1 (pointCircuit m.val p s).2 := by
  have hf := p.facts (List.all_eq_true.1 flagRecords_ready p hp)
  have hx := flag_input_bounds p.x hf.1
  have hx0 : 0<p.x := by omega
  let e := mapS (fun t s => evaluation (TC.factorLits shape18 t m.val) p.x s) (List.range 18) s
  obtain ⟨e1,e2,e3⟩ := mapS_spec (env := ENV)
    (fun t s => evaluation (TC.factorLits shape18 t m.val) p.x s) s (List.range 18)
    (fun t z s => Holds ENV s z (TC.dotv (P := shape18) D t m.val p.x))
    (fun _ _ _ _ h he => Holds.ext h he)
    (by
      intro t ht s' he hinv
      exact TC.evaluation_spec (P := shape18) D ch hinv (h0.trans he) (List.mem_range.1 ht)
        m.isLt hx0 (by
          have hd : shape18.dimOf m.val=8 := by fin_cases m <;> rfl
          simpa [hd] using hx.1))
    s (Ext.refl _) hs
  have hbits := forall2_holds_map e3
  have helen : e.1.length=18 := by simpa using Forall₂_length hbits
  let bs := (List.range 18).map fun t => TC.dotv (P := shape18) D t m.val p.x
  have hcnt : cntT bs=rawWeight D m p.x := countBits_eq_rawWeight D m p.x
  let high := counterRows e.1 7 0 e.1 [] e.2
  obtain ⟨h1,h2,h3,h4⟩ := counterRows_spec (k := 7) e.2 hbits e.1 0 [] e.2
    (by rfl) (by omega) (Ext.refl _) e1 (by simp) (by intro j hj hk;omega)
  have hi7 := (h4 7 (by omega) (by rw [helen];omega)).of_eq (by rw [hcnt])
  let neg := e.1.map Neg.neg
  have hneg := FlagLive14Capacity.holds_neg_map D ch (Forall₂_ext hbits h2)
  have hneglen : neg.length=18 := by simpa [neg] using helen
  let low := counterRows neg 13 0 neg [] high.2
  obtain ⟨l1,l2,l3,l4⟩ := counterRows_spec (k := 13) high.2 hneg neg 0 [] high.2
    (by rfl) (by omega) (Ext.refl _) h1 (by simp) (by intro j hj hk;omega)
  have hsum := FlagLive14Capacity.cntT_not_add bs
  have hsum18 : cntT (bs.map Bool.not)+rawWeight D m p.x=18 := by
    rw [← hcnt]
    simpa only [bs,List.length_map,List.length_range] using hsum
  have iff13 : 13≤cntT (bs.map Bool.not) ↔ rawWeight D m p.x≤5 := by omega
  have eq13 : decide (13≤cntT (bs.map Bool.not))=decide (rawWeight D m p.x≤5) := by simp only [iff13]
  have lo13 := (l4 13 (by omega) (by rw [hneglen];omega)).of_eq eq13
  exact ⟨l1,e2.trans (h2.trans l2),e3.imp (fun _ _ h => h.ext (h2.trans l2)),lo13,Holds.ext hi7 l2⟩

end Sl3Rank.Sat.FlagSixCommonLinesCapacity
#print axioms Sl3Rank.Sat.FlagSixCommonLinesCapacity.pointCircuit_spec
