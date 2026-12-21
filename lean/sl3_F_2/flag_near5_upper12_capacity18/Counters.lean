import sl3_F_2.flag_near5_upper12_capacity18.CNF

namespace Sl3Rank.Sat.FlagNearFiveUpper12Capacity
open TC SharedCounters Sl3Rank.Sl3
set_option maxHeartbeats 2200000
set_option maxRecDepth 100000
attribute [local irreducible] Inv
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

def RowSpec (m : Fin 3) (x : ℕ) (r : Row) (s : St) : Prop :=
  Holds ENV s r.low4 (decide (rawWeight D m x≤4)) ∧
  Holds ENV s r.high6 (decide (6≤rawWeight D m x)) ∧
  Holds ENV s r.inactive6 (decide (rawWeight D m x≤12))

theorem RowSpec.ext {m : Fin 3} {x : ℕ} {r : Row} {s s' : St}
    (h : RowSpec D ch m x r s) (he : Ext s s') : RowSpec D ch m x r s' :=
  ⟨Holds.ext h.1 he,Holds.ext h.2.1 he,Holds.ext h.2.2 he⟩

theorem pointCircuit_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s)
    (m : Fin 3) (x : ℕ) (hx0 : 0<x) (hx : x<256) :
    Inv ENV (pointCircuit m.val x s).2 ∧ Ext s (pointCircuit m.val x s).2 ∧
      RowSpec D ch m x (pointCircuit m.val x s).1 (pointCircuit m.val x s).2 := by
  let e := mapS (fun t s => evaluation (TC.factorLits shape18 t m.val) x s) (List.range 18) s
  obtain ⟨e1,e2,e3⟩ := mapS_spec (env := ENV)
    (fun t s => evaluation (TC.factorLits shape18 t m.val) x s) s (List.range 18)
    (fun t z s => Holds ENV s z (TC.dotv (P := shape18) D t m.val x))
    (fun _ _ _ _ h he => Holds.ext h he)
    (by
      intro t ht s' he hinv
      exact TC.evaluation_spec (P := shape18) D ch hinv (h0.trans he) (List.mem_range.1 ht)
        m.isLt hx0 (by
          have hd : shape18.dimOf m.val=8 := by fin_cases m <;> rfl
          simpa [hd] using hx))
    s (Ext.refl _) hs
  have hbits := forall2_holds_map e3
  have helen : e.1.length=18 := by simpa using Forall₂_length hbits
  let bs := (List.range 18).map fun t => TC.dotv (P := shape18) D t m.val x
  have hcnt : cntT bs=rawWeight D m x := countBits_eq_rawWeight D m x
  let high := counterRows e.1 6 0 e.1 [] e.2
  obtain ⟨h1,h2,h3,h4⟩ := counterRows_spec (k := 6) e.2 hbits e.1 0 [] e.2
    (by rfl) (by omega) (Ext.refl _) e1 (by simp) (by intro j hj hk;omega)
  have hi6 := (h4 6 (by omega) (by rw [helen];omega)).of_eq (by rw [hcnt])
  let neg := e.1.map Neg.neg
  have hneg := FlagLive14Capacity.holds_neg_map D ch (Forall₂_ext hbits h2)
  have hneglen : neg.length=18 := by simpa [neg] using helen
  let low := counterRows neg 14 0 neg [] high.2
  obtain ⟨l1,l2,l3,l4⟩ := counterRows_spec (k := 14) high.2 hneg neg 0 [] high.2
    (by rfl) (by omega) (Ext.refl _) h1 (by simp) (by intro j hj hk;omega)
  have hsum := FlagLive14Capacity.cntT_not_add bs
  have hsum18 : cntT (bs.map Bool.not)+rawWeight D m x=18 := by
    rw [← hcnt]
    simpa only [bs,List.length_map,List.length_range] using hsum
  have iff14 : 14≤cntT (bs.map Bool.not) ↔ rawWeight D m x≤4 := by omega
  have iff6 : 6≤cntT (bs.map Bool.not) ↔ rawWeight D m x≤12 := by omega
  have eq14 : decide (14≤cntT (bs.map Bool.not))=decide (rawWeight D m x≤4) := by simp only [iff14]
  have eq6 : decide (6≤cntT (bs.map Bool.not))=decide (rawWeight D m x≤12) := by simp only [iff6]
  have lo14 := (l4 14 (by omega) (by rw [hneglen];omega)).of_eq eq14
  have lo6 := (l4 6 (by omega) (by rw [hneglen];omega)).of_eq eq6
  exact ⟨l1,e2.trans (h2.trans l2),lo14,Holds.ext hi6 l2,lo6⟩

end Sl3Rank.Sat.FlagNearFiveUpper12Capacity
#print axioms Sl3Rank.Sat.FlagNearFiveUpper12Capacity.pointCircuit_spec
