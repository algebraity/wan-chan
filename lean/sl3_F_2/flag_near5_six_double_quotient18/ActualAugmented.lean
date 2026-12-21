import sl3_F_2.flag_near5_six_double_quotient18.ActualBSpan
import sl3_F_2.flag_near5_six_double_quotient18.LineProducts

namespace Sl3Rank.Sl3.FlagSix
open Matrix Finset Bits PC FlagFour AltThree AltThree.DoubleQuotient
set_option maxHeartbeats 3400000
set_option maxRecDepth 100000

def extendFun (f : Fin 7 → V3) (v : V3) : Fin 8 → V3 := Fin.lastCases v f

noncomputable def middleR (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=6) (hc : D.wt3 (vec 8 1)=5)
    (L : Matrix (Fin 3) (Fin 8) F2) : Fin 7 → V3 := fun t => L*ᵥ D.b (remainingEquiv D hD ha hb hc t)

noncomputable def middleK (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (L : Matrix (Fin 3) (Fin 8) F2) : V3 := aggregate (activeSlots D.b (vec 8 1))
      (fun t => quotientRows*ᵥ D.a t) (fun t => quotientRows*ᵥ D.c t) (fun t => L*ᵥ D.b t)

noncomputable def augmentedPair (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=6) (hc : D.wt3 (vec 8 1)=5)
    (L : Matrix (Fin 3) (Fin 8) F2) (α γ : V3) : Decomp (Fin 3) (Fin 3) (Fin 3) 8 :=
  ⟨extendFun (middleR D hD ha hb hc L) (middleK D L),
    extendFun (aR D hD ha hb hc) α,extendFun (cR D hD ha hb hc) γ⟩

theorem augmentedPair_eval (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=6) (hc : D.wt3 (vec 8 1)=5)
    (L : Matrix (Fin 3) (Fin 8) F2) (α γ : V3)
    (hA : ∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.a t=0 ∨ quotientRows*ᵥ D.a t=α)
    (hC : ∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.c t=0 ∨ quotientRows*ᵥ D.c t=γ)
    (hI : ∀ i j k,∑ t∈activeSlots D.a (vec 8 1),
      (L*ᵥ D.b t) i*(quotientRows*ᵥ D.a t) j*(quotientRows*ᵥ D.c t) k=0) :
    (augmentedPair D hD ha hb hc L α γ).eval=(D.swap12.map L quotientRows quotientRows).eval := by
  funext i j k
  change (∑ t : Fin 8,(extendFun (middleR D hD ha hb hc L) (middleK D L) t) i*
    (extendFun (aR D hD ha hb hc) α t) j*(extendFun (cR D hD ha hb hc) γ t) k)=
      ∑ t : Fin 18,(L*ᵥ D.b t) i*(quotientRows*ᵥ D.a t) j*(quotientRows*ᵥ D.c t) k
  rw [Fin.sum_univ_castSucc]
  simp only [extendFun,Fin.lastCases_castSucc,Fin.lastCases_last]
  have hsplit := sum_all_eq_remaining_K D hD ha hb hc
    (fun t => (L*ᵥ D.b t) i*(quotientRows*ᵥ D.a t) j*(quotientRows*ᵥ D.c t) k) (hI i j k)
  have hK : (∑ t∈activeSlots D.b (vec 8 1),
      (L*ᵥ D.b t) i*(quotientRows*ᵥ D.a t) j*(quotientRows*ᵥ D.c t) k)=middleK D L i*α j*γ k := by
    calc
      _ = ∑ t∈activeSlots D.b (vec 8 1),
          (quotientRows*ᵥ D.a t) j*(L*ᵥ D.b t) i*(quotientRows*ᵥ D.c t) k := by
        apply sum_congr rfl
        intro t _
        ring
      _ = α j*middleK D L i*γ k := line_weighted_sum _ _ _ _ α γ hA hC j i k
      _ = _ := by ring
  rw [hK] at hsplit
  exact hsplit.symm

end Sl3Rank.Sl3.FlagSix
#print axioms Sl3Rank.Sl3.FlagSix.augmentedPair_eval
