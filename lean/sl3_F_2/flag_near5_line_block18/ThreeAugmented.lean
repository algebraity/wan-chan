import sl3_F_2.flag_near5_line_block18.Sliced
import sl3_F_2.flag_near5_line_block18.ThreeCompression

namespace Sl3Rank.Sl3.FlagLine
open Matrix Finset Bits PC FlagFour AltThree
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

noncomputable def middleThree (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (L : Matrix (Fin 3) (Fin 8) F2) (i : Fin 3) : V3 :=
  AltThree.FlagLine.aggregateThree (activeSlots D.b (vec 8 1))
    (fun t => quotientRows*ᵥ D.a t) (fun t => L*ᵥ D.b t) (fun t => quotientRows*ᵥ D.c t) i

noncomputable def augmentedThree (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5)
    (L : Matrix (Fin 3) (Fin 8) F2) (α : V3) :
    Decomp (Fin 3) (Fin 3) (Fin 3) ((13-D.wt2 (vec 8 1))+3) :=
  ⟨Fin.append (middleR D hD ha hc L) (middleThree D L),
    Fin.append (aR D hD ha hc) (fun _ : Fin 3 => α),
    Fin.append (cR D hD ha hc) AltThree.FlagLine.basisThree⟩

theorem augmentedThree_eval (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5)
    (L : Matrix (Fin 3) (Fin 8) F2) (α : V3)
    (hA : ∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.a t=0 ∨ quotientRows*ᵥ D.a t=α)
    (hI : ∀ i j k,∑ t∈activeSlots D.a (vec 8 1),
      (L*ᵥ D.b t) i*(quotientRows*ᵥ D.a t) j*(quotientRows*ᵥ D.c t) k=0) :
    (augmentedThree D hD ha hc L α).eval=(D.swap12.map L quotientRows quotientRows).eval := by
  funext i j k
  change (∑ t : Fin ((13-D.wt2 (vec 8 1))+3),
    Fin.append (middleR D hD ha hc L) (middleThree D L) t i*
    Fin.append (aR D hD ha hc) (fun _ : Fin 3 => α) t j*
    Fin.append (cR D hD ha hc) AltThree.FlagLine.basisThree t k)=
      ∑ t : Fin 18,(L*ᵥ D.b t) i*(quotientRows*ᵥ D.a t) j*(quotientRows*ᵥ D.c t) k
  rw [Fin.sum_univ_add]
  simp only [Fin.append_left,Fin.append_right]
  rw [AltThree.FlagLine.basis_sum]
  have hsplit := sum_all_eq_remaining_K D hD ha hc
    (fun t => (L*ᵥ D.b t) i*(quotientRows*ᵥ D.a t) j*(quotientRows*ᵥ D.c t) k) (hI i j k)
  have hK : (∑ t∈activeSlots D.b (vec 8 1),
      (L*ᵥ D.b t) i*(quotientRows*ᵥ D.a t) j*(quotientRows*ᵥ D.c t) k)=middleThree D L k i*α j := by
    calc
      _ = ∑ t∈activeSlots D.b (vec 8 1),
          (quotientRows*ᵥ D.a t) j*(L*ᵥ D.b t) i*(quotientRows*ᵥ D.c t) k := by
        apply sum_congr rfl
        intro t _
        ring
      _ = α j*middleThree D L k i := AltThree.FlagLine.line_full_sum _ _ _ _ α hA j i k
      _ = _ := by ring
  rw [hK] at hsplit
  exact hsplit.symm

end Sl3Rank.Sl3.FlagLine
#print axioms Sl3Rank.Sl3.FlagLine.augmentedThree_eval
