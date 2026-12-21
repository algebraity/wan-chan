import Sl3Rank.Complement

namespace Sl3Rank.Sl3.SemP3H4Coordinates
open Matrix Finset
set_option maxHeartbeats 2400000
abbrev V := Fin 8 → F2

/-- Exact full C_I formula from the original five-column frame and its
actual matrix identity. All full common C lift coordinates are retained. -/
theorem original_outside_C_formula (M : Matrix (Fin 8) (Fin 8) F2)
    (B C : Fin 5 → V) (d : Fin 4 → V)
    (hM : M=∑ i,Matrix.vecMulVec (C i) (B i))
    (hB : B 4=B 2+B 3)
    (hdual : ∀ i j : Fin 4,B i.castSucc ⬝ᵥ d j=if i=j then 1 else 0) :
    C 0=M*ᵥd 0 ∧ C 1=M*ᵥd 1 ∧
    C 2=C 4+M*ᵥd 2 ∧ C 3=C 4+M*ᵥd 3 := by
  have he (j : Fin 4) : M*ᵥd j=∑ i,(B i ⬝ᵥ d j) • C i := by
    rw [hM,Matrix.sum_mulVec]
    apply Finset.sum_congr rfl
    intro i hi
    ext k
    simp only [Matrix.mulVec,dotProduct,Matrix.vecMulVec_apply,Pi.smul_apply,smul_eq_mul,Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro j hj
    ring
  have h0 := he 0
  have h1 := he 1
  have h2 := he 2
  have h3 := he 3
  have hd0 (j : Fin 4) : B 0 ⬝ᵥ d j=if (0 : Fin 4)=j then 1 else 0 := by simpa using hdual 0 j
  have hd1 (j : Fin 4) : B 1 ⬝ᵥ d j=if (1 : Fin 4)=j then 1 else 0 := by simpa using hdual 1 j
  have hd2 (j : Fin 4) : B 2 ⬝ᵥ d j=if (2 : Fin 4)=j then 1 else 0 := by simpa using hdual 2 j
  have hd3 (j : Fin 4) : B 3 ⬝ᵥ d j=if (3 : Fin 4)=j then 1 else 0 := by simpa using hdual 3 j
  have hb4 (j : Fin 4) : B 4 ⬝ᵥ d j=(if (2 : Fin 4)=j then 1 else 0)+(if (3 : Fin 4)=j then 1 else 0) := by
    rw [hB,add_dotProduct,hd2,hd3]
  have hp0 : M*ᵥd 0=C 0 := by simpa [Fin.sum_univ_succ,hb4,hd0,hd1,hd2,hd3] using h0
  have hp1 : M*ᵥd 1=C 1 := by simpa [Fin.sum_univ_succ,hb4,hd0,hd1,hd2,hd3] using h1
  have hp2 : M*ᵥd 2=C 2+C 4 := by simpa [Fin.sum_univ_succ,hb4,hd0,hd1,hd2,hd3] using h2
  have hp3 : M*ᵥd 3=C 3+C 4 := by simpa [Fin.sum_univ_succ,hb4,hd0,hd1,hd2,hd3] using h3
  have hz : C 4+C 4=0 := by ext k;exact F2.add_self _
  refine ⟨hp0.symm,hp1.symm,?_,?_⟩
  · rw [hp2,add_comm (C 4) (C 2+C 4),add_assoc,hz,add_zero]
  · rw [hp3,add_comm (C 4) (C 3+C 4),add_assoc,hz,add_zero]

private theorem eq_add_of_full_add_eq (a b c : V) (h : a+b=c) : a=c+b := by
  have hz : b+b=0 := by ext k;exact F2.add_self _
  calc
    a=(a+b)+b := by rw [add_assoc,hz,add_zero]
    _=c+b := by rw [h]

/-- The full H middle solution follows from the actual two-plane defect
matrix and original H first columns, retaining both free full B lifts. -/
theorem original_H_middle_formula (u v du dv : V) (B : Fin 4 → V)
    (hli : LinearIndependent F2 (![u,v] : Fin 2 → V))
    (hM : Matrix.vecMulVec u du+Matrix.vecMulVec v dv=
      ∑ i,Matrix.vecMulVec ((![v,v+u,u,u] : Fin 4 → V) i) (B i)) :
    B 0=dv+du+B 2+B 3 ∧ B 1=du+B 2+B 3 := by
  have hcoef (k : Fin 8) :
      du k+B 1 k+B 2 k+B 3 k=0 ∧ dv k+B 0 k+B 1 k=0 := by
    let g : Fin 2 → F2 := ![du k+B 1 k+B 2 k+B 3 k,dv k+B 0 k+B 1 k]
    have hrel : (∑ i : Fin 2,g i • (![u,v] : Fin 2 → V) i)=0 := by
      ext q
      have hh := congrArg (fun M => M q k) hM
      simp only [Matrix.add_apply,Matrix.vecMulVec_apply,Matrix.sum_apply,
        Fin.sum_univ_succ,Fin.sum_univ_zero,Matrix.cons_val_zero,Matrix.cons_val_succ,
        Pi.add_apply,add_zero] at hh
      simp only [g,Fin.sum_univ_succ,Fin.sum_univ_zero,Matrix.cons_val_zero,
        Matrix.cons_val_succ,Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Pi.add_apply,
        Pi.zero_apply,add_zero]
      calc
        (du k+B 1 k+B 2 k+B 3 k)*u q+(dv k+B 0 k+B 1 k)*v q=
          (u q*du k+v q*dv k)+(v q*B 0 k+((v q+u q)*B 1 k+(u q*B 2 k+u q*B 3 k))) := by ring
        _=0 := by rw [hh];exact F2.add_self _
    have hv := (Fintype.linearIndependent_iff.1 hli) g hrel
    exact ⟨by simpa [g] using hv 0,
      by simpa [g] using hv 1⟩
  have hdu : B 1+B 2+B 3=du := by
    ext k
    have hh := (hcoef k).1
    have he : du k+(B 1 k+B 2 k+B 3 k)=0 := by simpa only [add_assoc] using hh
    have hc := congrArg (fun z => z+du k) he
    have hcancel : du k+(B 1 k+B 2 k+B 3 k)+du k=B 1 k+B 2 k+B 3 k := by
      calc
        _=(du k+du k)+(B 1 k+B 2 k+B 3 k) := by abel
        _=_ := by rw [F2.add_self,zero_add]
    simpa only [hcancel,zero_add,Pi.add_apply] using hc
  have hdv : B 0+B 1=dv := by
    ext k
    have hh := (hcoef k).2
    have he : dv k+(B 0 k+B 1 k)=0 := by simpa only [add_assoc] using hh
    have hc := congrArg (fun z => z+dv k) he
    have hcancel : dv k+(B 0 k+B 1 k)+dv k=B 0 k+B 1 k := by
      calc
        _=(dv k+dv k)+(B 0 k+B 1 k) := by abel
        _=_ := by rw [F2.add_self,zero_add]
    simpa only [hcancel,zero_add,Pi.add_apply] using hc
  have hB1a := eq_add_of_full_add_eq (B 1+B 2) (B 3) du hdu
  have hB1b := eq_add_of_full_add_eq (B 1) (B 2) (du+B 3) hB1a
  have hB1 : B 1=du+B 2+B 3 := by rw [hB1b];abel
  have hB0 := eq_add_of_full_add_eq (B 0) (B 1) dv hdv
  exact ⟨by rw [hB0,hB1];abel,hB1⟩

end Sl3Rank.Sl3.SemP3H4Coordinates
#print axioms Sl3Rank.Sl3.SemP3H4Coordinates.original_outside_C_formula

#print axioms Sl3Rank.Sl3.SemP3H4Coordinates.original_H_middle_formula
