import sl3_F_2.flag_near5_nine_obstruction18.SixSums
import sl3_F_2.flag_near5_line_block18.Sliced

namespace Sl3Rank.Sl3.FlagNine
open Matrix Finset Bits PC FlagFour AltThree AltThree.PlaneGeometry
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

noncomputable def middleSix (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (L : Matrix (Fin 3) (Fin 8) F2) (a : Fin 7) : Fin 6 → V3 :=
  aggregateSix (activeSlots D.b (vec 8 1)) (fun t => quotientRows*ᵥ D.a t)
    (fun t => L*ᵥ D.b t) (fun t => quotientRows*ᵥ D.c t) a

noncomputable def augmentedSix (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5)
    (L : Matrix (Fin 3) (Fin 8) F2) (a : Fin 7) :
    Decomp (Fin 3) (Fin 3) (Fin 3) ((13-D.wt2 (vec 8 1))+6) :=
  ⟨Fin.append (FlagLine.middleR D hD ha hc L) (middleSix D L a),
    Fin.append (FlagLine.aR D hD ha hc) (halfLeft a),
    Fin.append (FlagLine.cR D hD ha hc) (halfRight)⟩

theorem augmentedSix_eval (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5)
    (L : Matrix (Fin 3) (Fin 8) F2) (a : Fin 7)
    (hA : ∀ t∈activeSlots D.b (vec 8 1),vec 3 (a.val+1) ⬝ᵥ (quotientRows*ᵥ D.a t)=0)
    (hI : ∀ i j k,∑ t∈activeSlots D.a (vec 8 1),
      (L*ᵥ D.b t) i*(quotientRows*ᵥ D.a t) j*(quotientRows*ᵥ D.c t) k=0) :
    (augmentedSix D hD ha hc L a).eval=(D.swap12.map L quotientRows quotientRows).eval := by
  funext i j k
  change (∑ t : Fin ((13-D.wt2 (vec 8 1))+6),
    Fin.append (FlagLine.middleR D hD ha hc L) (middleSix D L a) t i*
    Fin.append (FlagLine.aR D hD ha hc) (halfLeft a) t j*
    Fin.append (FlagLine.cR D hD ha hc) (halfRight) t k)=
      ∑ t : Fin 18,(L*ᵥ D.b t) i*(quotientRows*ᵥ D.a t) j*(quotientRows*ᵥ D.c t) k
  rw [Fin.sum_univ_add]
  simp only [Fin.append_left,Fin.append_right]
  have hsplit := FlagLine.sum_all_eq_remaining_K D hD ha hc
    (fun t => (L*ᵥ D.b t) i*(quotientRows*ᵥ D.a t) j*(quotientRows*ᵥ D.c t) k) (hI i j k)
  have hK : (∑ t∈activeSlots D.b (vec 8 1),
      (L*ᵥ D.b t) i*(quotientRows*ᵥ D.a t) j*(quotientRows*ᵥ D.c t) k)=
      ∑ l : Fin 6,middleSix D L a l i*halfLeft a l j*halfRight l k := by
    calc
      _ = ∑ t∈activeSlots D.b (vec 8 1),
          (quotientRows*ᵥ D.a t) j*(L*ᵥ D.b t) i*(quotientRows*ᵥ D.c t) k := by
        apply sum_congr rfl
        intro t _
        ring
      _ = _ := six_weighted_sum _ _ _ _ a hA i j k
  rw [hK] at hsplit
  exact hsplit.symm

end Sl3Rank.Sl3.FlagNine
#print axioms Sl3Rank.Sl3.FlagNine.augmentedSix_eval
