import sl3_F_2.flag_near5_tight_four_obstruction18.ProjectionTerms

namespace Sl3Rank.Sl3.FlagFour
open Matrix Finset Bits PC
set_option maxHeartbeats 2600000
set_option maxRecDepth 100000

noncomputable def sampled (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=4) (hc : D.wt3 (vec 8 1)=5)
    (E : Decomp (Fin 3) (Fin 3) (Fin 3) 18) : Decomp (Fin 3) (Fin 3) (Fin 3) 9 :=
  ⟨fun t => E.a (remainingEquiv D hD ha hb hc t),
   fun t => E.b (remainingEquiv D hD ha hb hc t),
   fun t => E.c (remainingEquiv D hD ha hb hc t)⟩

theorem sampled_eval (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=4) (hc : D.wt3 (vec 8 1)=5)
    (E : Decomp (Fin 3) (Fin 3) (Fin 3) 18)
    (hI : ∀ i j k,∑ t∈activeSlots D.a (vec 8 1),E.a t i*E.b t j*E.c t k=0)
    (hK : ∀ i j k,∑ t∈activeSlots D.b (vec 8 1),E.a t i*E.b t j*E.c t k=0) :
    (sampled D hD ha hb hc E).eval=E.eval := by
  funext i j k
  change (∑ t : Fin 9,E.a (remainingEquiv D hD ha hb hc t) i*
    E.b (remainingEquiv D hD ha hb hc t) j*E.c (remainingEquiv D hD ha hb hc t) k)=
    ∑ t : Fin 18,E.a t i*E.b t j*E.c t k
  rw [sum_remaining D hD ha hb hc (fun t => E.a t i*E.b t j*E.c t k)]
  exact (sum_all_eq_remaining D hD ha hc _ (hI i j k) (hK i j k)).symm

noncomputable def acDecomp (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=4) (hc : D.wt3 (vec 8 1)=5) :=
  sampled D hD ha hb hc (D.swap12.map sliceRows quotientRows quotientRows)

noncomputable def baDecomp (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=4) (hc : D.wt3 (vec 8 1)=5) :=
  sampled D hD ha hb hc (D.swap12.swap23.swap12.map sliceRows quotientRows quotientRows)

noncomputable def bcDecomp (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=4) (hc : D.wt3 (vec 8 1)=5) :=
  sampled D hD ha hb hc (D.map sliceRows quotientRows quotientRows)

noncomputable def cubeDecomp (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=4) (hc : D.wt3 (vec 8 1)=5) :=
  sampled D hD ha hb hc (D.map quotientRows quotientRows quotientRows)

theorem acDecomp_eval (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=4) (hc : D.wt3 (vec 8 1)=5) :
    (acDecomp D hD ha hb hc).eval=AltThree.tensor := by
  unfold acDecomp
  rw [sampled_eval D hD ha hb hc]
  · rw [Decomp.eval_map,Decomp.eval_swap12,hD,tau_isSymm.swap12_eq,slice_tensor_checked]
  · exact ac_sum_I_zero D hD ha hc
  · intro i j k
    apply sum_eq_zero
    intro t ht
    change (sliceRows *ᵥ D.b t) i*(quotientRows *ᵥ D.a t) j*(quotientRows *ᵥ D.c t) k=0
    rw [(quotient_zero_on_K D hD hb t ht).1]
    simp

theorem baDecomp_eval (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=4) (hc : D.wt3 (vec 8 1)=5) :
    (baDecomp D hD ha hb hc).eval=AltThree.tensor := by
  unfold baDecomp
  rw [sampled_eval D hD ha hb hc]
  · rw [Decomp.eval_map,Decomp.eval_swap12,Decomp.eval_swap23,Decomp.eval_swap12,hD,
      tau_isSymm.swap12_eq,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq,slice_tensor_checked]
  · intro i j k
    apply sum_eq_zero
    intro t ht
    change (sliceRows *ᵥ D.c t) i*(quotientRows *ᵥ D.b t) j*(quotientRows *ᵥ D.a t) k=0
    rw [quotient_zero_on_I D hD ha hc t ht]
    simp
  · intro i j k
    apply sum_eq_zero
    intro t ht
    change (sliceRows *ᵥ D.c t) i*(quotientRows *ᵥ D.b t) j*(quotientRows *ᵥ D.a t) k=0
    rw [(quotient_zero_on_K D hD hb t ht).1]
    simp

theorem bcDecomp_eval (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=4) (hc : D.wt3 (vec 8 1)=5) :
    (bcDecomp D hD ha hb hc).eval=AltThree.tensor := by
  unfold bcDecomp
  rw [sampled_eval D hD ha hb hc]
  · rw [Decomp.eval_map,hD,slice_tensor_checked]
  · intro i j k
    apply sum_eq_zero
    intro t ht
    change (sliceRows *ᵥ D.a t) i*(quotientRows *ᵥ D.b t) j*(quotientRows *ᵥ D.c t) k=0
    rw [quotient_zero_on_I D hD ha hc t ht]
    simp
  · intro i j k
    apply sum_eq_zero
    intro t ht
    change (sliceRows *ᵥ D.a t) i*(quotientRows *ᵥ D.b t) j*(quotientRows *ᵥ D.c t) k=0
    rw [(quotient_zero_on_K D hD hb t ht).2]
    simp

theorem cubeDecomp_eval (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=4) (hc : D.wt3 (vec 8 1)=5) :
    (cubeDecomp D hD ha hb hc).eval=0 := by
  unfold cubeDecomp
  rw [sampled_eval D hD ha hb hc]
  · rw [Decomp.eval_map,hD,radical_cube_checked]
  · intro i j k
    apply sum_eq_zero
    intro t ht
    change (quotientRows *ᵥ D.a t) i*(quotientRows *ᵥ D.b t) j*(quotientRows *ᵥ D.c t) k=0
    rw [quotient_zero_on_I D hD ha hc t ht]
    simp
  · intro i j k
    apply sum_eq_zero
    intro t ht
    change (quotientRows *ᵥ D.a t) i*(quotientRows *ᵥ D.b t) j*(quotientRows *ᵥ D.c t) k=0
    rw [(quotient_zero_on_K D hD hb t ht).1]
    simp

end Sl3Rank.Sl3.FlagFour
#print axioms Sl3Rank.Sl3.FlagFour.acDecomp_eval
#print axioms Sl3Rank.Sl3.FlagFour.baDecomp_eval
#print axioms Sl3Rank.Sl3.FlagFour.bcDecomp_eval
#print axioms Sl3Rank.Sl3.FlagFour.cubeDecomp_eval
