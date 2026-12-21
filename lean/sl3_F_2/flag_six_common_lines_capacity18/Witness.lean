import sl3_F_2.flag_six_common_lines_capacity18.Projection

namespace Sl3Rank.Sat.FlagSixCommonLinesCapacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive PC Matrix Finset Bits
set_option maxHeartbeats 2600000
set_option maxRecDepth 100000

def family (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (m : ℕ) : Fin 18 → Fin 8 → F2 :=
  if m=0 then D.a else if m=1 then D.b else D.c

def orderedD (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (m : Fin 3) :
    Decomp (Fin 8) (Fin 8) (Fin 8) 18 :=
  if m=0 then D else if m=1 then D.swap12 else D.swap23.swap12

theorem ordered_eval (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau) (m : Fin 3) :
    (orderedD D m).eval=tau := by
  fin_cases m <;> simp [orderedD,Decomp.eval_swap12,Decomp.eval_swap23,hD,
    tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]

theorem ordered_a (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (m : Fin 3) :
    (orderedD D m).a=family D m.val := by fin_cases m <;> rfl

theorem ordered_others (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (m : Fin 3) :
    (orderedD D m).b=family D ((others m.val).getD 0 0) ∧
    (orderedD D m).c=family D ((others m.val).getD 1 0) := by fin_cases m <;> exact ⟨rfl,rfl⟩

theorem dotv_family (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (m : Fin 3) (t : Fin 18) (x : ℕ) :
    TC.dotv (P := shape18) D t m x=decide (family D m t ⬝ᵥ vec 8 x=1) := by
  fin_cases m <;> simp [family,TC.dotv0,TC.dotv1,TC.dotv2]

def aBit (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (m : ℕ) (p : FlagRec) (t : ℕ) : Bool :=
  TC.dotv (P := shape18) D t m p.x

def projBit (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (m : ℕ) (p : FlagRec) (t j : ℕ) : Bool :=
  TC.dotv (P := shape18) D t m (p.rows.getD j 0)

def WitnessSpec (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (lines : ℕ → ℕ → ℕ → ℕ → Bool) (marks : ℕ → ℕ → ℕ → ℕ → Bool) : Prop :=
  ∀ (i : ℕ) (_ : i<21) (m : ℕ) (hm : m<3),rawWeight D ⟨m,hm⟩ (FlagLive14Capacity.flagAt i).x=6 →
    (∀ k<2,((List.range 4).map (lines i m k)).any id=true) ∧
    (∀ k<2,∀ t<18,∀ j<4,aBit D m (FlagLive14Capacity.flagAt i) t=true →
      projBit D ((others m).getD k 0) (FlagLive14Capacity.flagAt i) t j=
        (marks i m k t && lines i m k j)) ∧
    (∀ k<2,2≤cntT ((List.range 18).map fun t => aBit D m (FlagLive14Capacity.flagAt i) t && marks i m k t)) ∧
    xorList ((List.range 18).map fun t =>
      (aBit D m (FlagLive14Capacity.flagAt i) t && marks i m 0 t) &&
      (aBit D m (FlagLive14Capacity.flagAt i) t && marks i m 1 t))=false

end Sl3Rank.Sat.FlagSixCommonLinesCapacity
