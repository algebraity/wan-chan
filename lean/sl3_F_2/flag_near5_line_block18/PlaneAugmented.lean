import sl3_F_2.flag_near5_line_block18.BSpan
import sl3_F_2.flag_near5_line_block18.PlaneCompression

namespace Sl3Rank.Sl3.FlagLine
open Matrix Finset Bits PC FlagFour AltThree
set_option maxHeartbeats 3600000
set_option maxRecDepth 100000

noncomputable def middleR (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5)
    (L : Matrix (Fin 3) (Fin 8) F2) : Fin (13-D.wt2 (vec 8 1)) → V3 :=
  fun t => L*ᵥ D.b (remainingEquiv D hD ha hc t)

noncomputable def middleK (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (L : Matrix (Fin 3) (Fin 8) F2) (r : Fin 7) (i : Fin 2) : V3 :=
  AltThree.FlagLine.aggregate (activeSlots D.b (vec 8 1))
    (fun t => quotientRows*ᵥ D.a t) (fun t => L*ᵥ D.b t)
    (fun t => quotientRows*ᵥ D.c t) (AltThree.FlagLine.coord r i)

noncomputable def augmentedPair (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5)
    (L : Matrix (Fin 3) (Fin 8) F2) (α : V3) (r : Fin 7) :
    Decomp (Fin 3) (Fin 3) (Fin 3) ((13-D.wt2 (vec 8 1))+2) :=
  ⟨Fin.append (middleR D hD ha hc L) (middleK D L r),
    Fin.append (aR D hD ha hc) ![α,α],
    Fin.append (cR D hD ha hc) ![AltThree.FlagLine.planeA r,AltThree.FlagLine.planeC r]⟩

theorem augmentedPair_eval (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5)
    (L : Matrix (Fin 3) (Fin 8) F2) (α : V3) (r : Fin 7)
    (hA : ∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.a t=0 ∨ quotientRows*ᵥ D.a t=α)
    (hC : ∀ t∈activeSlots D.b (vec 8 1),vec 3 (r.val+1) ⬝ᵥ (quotientRows*ᵥ D.c t)=0)
    (hI : ∀ i j k,∑ t∈activeSlots D.a (vec 8 1),
      (L*ᵥ D.b t) i*(quotientRows*ᵥ D.a t) j*(quotientRows*ᵥ D.c t) k=0) :
    (augmentedPair D hD ha hc L α r).eval=(D.swap12.map L quotientRows quotientRows).eval := by
  funext i j k
  change (∑ t : Fin ((13-D.wt2 (vec 8 1))+2),
    Fin.append (middleR D hD ha hc L) (middleK D L r) t i*
    Fin.append (aR D hD ha hc) ![α,α] t j*
    Fin.append (cR D hD ha hc) ![AltThree.FlagLine.planeA r,AltThree.FlagLine.planeC r] t k)=
      ∑ t : Fin 18,(L*ᵥ D.b t) i*(quotientRows*ᵥ D.a t) j*(quotientRows*ᵥ D.c t) k
  rw [Fin.sum_univ_add]
  simp only [Fin.append_left,Fin.append_right,Fin.sum_univ_two,Matrix.cons_val_zero,Matrix.cons_val_one]
  have hsplit := sum_all_eq_remaining_K D hD ha hc
    (fun t => (L*ᵥ D.b t) i*(quotientRows*ᵥ D.a t) j*(quotientRows*ᵥ D.c t) k) (hI i j k)
  have hK : (∑ t∈activeSlots D.b (vec 8 1),
      (L*ᵥ D.b t) i*(quotientRows*ᵥ D.a t) j*(quotientRows*ᵥ D.c t) k)=
      middleK D L r 0 i*α j*AltThree.FlagLine.planeA r k+
        middleK D L r 1 i*α j*AltThree.FlagLine.planeC r k := by
    calc
      _ = ∑ t∈activeSlots D.b (vec 8 1),
          (quotientRows*ᵥ D.a t) j*(L*ᵥ D.b t) i*(quotientRows*ᵥ D.c t) k := by
        apply sum_congr rfl
        intro t _
        ring
      _ = α j*(middleK D L r 0 i*AltThree.FlagLine.planeA r k+
          middleK D L r 1 i*AltThree.FlagLine.planeC r k) :=
            AltThree.FlagLine.line_plane_sum _ _ _ _ α r hA hC j i k
      _ = _ := by ring
  rw [hK] at hsplit
  exact hsplit.symm

end Sl3Rank.Sl3.FlagLine
#print axioms Sl3Rank.Sl3.FlagLine.augmentedPair_eval
