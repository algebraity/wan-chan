import sl3_F_2.rank4_low_direction_capacity18.CNF

namespace Sl3Rank.Sat.Rank4LowDirectionCapacity
open TC SharedCounters Sl3Rank.Sl3
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000
attribute [local irreducible] Inv
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

theorem inactiveCircuit_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s)
    (m : Fin 3) (y : ℕ) (hy0 : 0<y) (hy : y<256) :
    GateSpec ENV s (inactiveCircuit m.val y s) (decide (rawWeight D m y≤6)) := by
  let e := mapS (fun t s => evaluation (TC.factorLits shape18 t m.val) y s) (List.range 18) s
  obtain ⟨e1,e2,e3⟩ := mapS_spec (env := ENV)
    (fun t s => evaluation (TC.factorLits shape18 t m.val) y s) s (List.range 18)
    (fun t z s => Holds ENV s z (TC.dotv (P := shape18) D t m.val y))
    (fun _ _ _ _ h he => h.ext he)
    (by
      intro t ht s' he hinv
      exact TC.evaluation_spec (P := shape18) D ch hinv (h0.trans he) (List.mem_range.1 ht)
        m.isLt hy0 (by
          have hd : shape18.dimOf m.val=8 := by cases m.val <;> rfl
          simpa [hd] using hy))
    s (Ext.refl _) hs
  have hbits := forall2_holds_map e3
  have hneg := FlagLive14Capacity.holds_neg_map D ch hbits
  have hl : (e.1.map Neg.neg).length=18 := by
    have hlen := Forall₂_length hbits
    simpa using hlen
  let bs := ((List.range 18).map fun t => TC.dotv (P := shape18) D t m.val y).map Bool.not
  obtain ⟨c1,c2,c3,c4⟩ := counterRows_spec (k := 12) e.2 hneg (e.1.map Neg.neg) 0 [] e.2
    (by rfl) (by omega) (Ext.refl _) e1 (by simp) (by intro j hj hk;omega)
  have hc := c4 12 (by omega) (by rw [hl];omega)
  have hsum := FlagLive14Capacity.cntT_not_add ((List.range 18).map fun t => TC.dotv (P := shape18) D t m.val y)
  have hcnt : cntT ((List.range 18).map fun t => TC.dotv (P := shape18) D t m.val y)=rawWeight D m y :=
    countBits_eq_rawWeight D m y
  have hiff : 12≤cntT bs ↔ rawWeight D m y≤6 := by
    change cntT bs+cntT ((List.range 18).map fun t => TC.dotv (P := shape18) D t m.val y)=18 at hsum
    rw [hcnt] at hsum
    omega
  have heq : decide (12≤cntT bs)=decide (rawWeight D m y≤6) := by simp only [hiff]
  exact ⟨c1,e2.trans c2,hc.of_eq heq⟩

end Sl3Rank.Sat.Rank4LowDirectionCapacity
#print axioms Sl3Rank.Sat.Rank4LowDirectionCapacity.inactiveCircuit_spec
