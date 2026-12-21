import sl3_F_2.flag_near5_exclusion18.CertificateRounds

namespace Sl3Rank.BinaryMinor
open Matrix Finset
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

abbrev SlotMatrices := Fin 13 → Matrix (Fin 7) (Fin 7) F2

def embed (t : Fin 13) (M : Matrix (Fin 7) (Fin 7) F2) : SlotMatrices :=
  fun z i j => if z=t then M i j else 0

/-- Actual factors in displayed full domains yield a complete expansion in
all allowed outer products, including zero factors and dependent basis lists. -/
theorem outer_expansion {u v : ℕ} (U : Fin u → Fin 7 → F2) (V : Fin v → Fin 7 → F2)
    (a b : Fin 7 → F2) (ha : a∈Submodule.span F2 (Set.range U)) (hb : b∈Submodule.span F2 (Set.range V)) :
    ∃ w : Fin u × Fin v → F2,∀ i j,a i*b j=∑ k,w k*(U k.1 i*V k.2 j) := by
  obtain ⟨c,hc⟩ := (Submodule.mem_span_range_iff_exists_fun F2).1 ha
  obtain ⟨d,hd⟩ := (Submodule.mem_span_range_iff_exists_fun F2).1 hb
  refine ⟨fun k => c k.1*d k.2,?_⟩
  intro i j
  rw [← hc,← hd]
  simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Fintype.sum_prod_type,Finset.sum_mul,Finset.mul_sum]
  rw [Finset.sum_comm]
  apply sum_congr rfl
  intro r _
  apply sum_congr rfl
  intro s _
  ring

/-- The full ordinary slot-matrix family belongs to the span of the literal
allowed generators. Coverage of every outer basis product is an explicit premise. -/
theorem ordinary_generator_coefficients {n : ℕ} (du dv : Fin 13 → ℕ)
    (U : ∀ t,Fin (du t) → Fin 7 → F2) (V : ∀ t,Fin (dv t) → Fin 7 → F2)
    (a b : Fin 13 → Fin 7 → F2) (G : Fin n → SlotMatrices)
    (ha : ∀ t,a t∈Submodule.span F2 (Set.range (U t)))
    (hb : ∀ t,b t∈Submodule.span F2 (Set.range (V t)))
    (hG : ∀ t i j,∃ p, G p=embed t (fun r s => U t i r*V t j s)) :
    ∃ w : Fin n → F2,∀ t i j,a t i*b t j=∑ p,w p*G p t i j := by
  classical
  let S := Submodule.span F2 (Set.range G)
  have hblock (t : Fin 13) : (embed t (fun i j => a t i*b t j) : SlotMatrices)∈S := by
    obtain ⟨c,hc⟩ := outer_expansion (U t) (V t) (a t) (b t) (ha t) (hb t)
    have he : (embed t (fun i j => a t i*b t j) : SlotMatrices)=
        ∑ k : Fin (du t) × Fin (dv t),c k • embed t (fun r s => U t k.1 r*V t k.2 s) := by
      ext z r s
      by_cases hz : z=t
      · subst z
        simpa only [Finset.sum_apply,Matrix.sum_apply,Pi.smul_apply,Matrix.smul_apply,smul_eq_mul,embed,ite_true] using hc r s
      · simp [hz,embed,Matrix.sum_apply,Matrix.smul_apply,ite_apply]
    rw [he]
    apply Submodule.sum_mem
    intro k _
    apply Submodule.smul_mem
    obtain ⟨p,hp⟩ := hG t k.1 k.2
    exact Submodule.subset_span ⟨p,hp⟩
  have he : (fun t i j => a t i*b t j : SlotMatrices)=∑ t : Fin 13,embed t (fun i j => a t i*b t j) := by
    ext t i j
    simp [embed,Matrix.sum_apply,ite_apply]
  have hall : (fun t i j => a t i*b t j : SlotMatrices)∈S := by
    rw [he]
    exact Submodule.sum_mem _ (fun t _ => hblock t)
  obtain ⟨w,hw⟩ := (Submodule.mem_span_range_iff_exists_fun F2 (v := G)).1 hall
  refine ⟨w,?_⟩
  intro t i j
  have hh := congrArg (fun M : SlotMatrices => M t i j) hw
  simpa only [Finset.sum_apply,Matrix.sum_apply,Pi.smul_apply,Matrix.smul_apply,smul_eq_mul] using hh.symm

/-- Ordinary domain factors and the displayed tensor equation instantiate
all source coefficient equations. No independent slot-matrix parameters are
assumed to come from rank-one factors; they are derived from those factors. -/
theorem ordinary_coefficient_equations {n : ℕ} (q : Fin 13 → Fin 4 → F2)
    (a b : Fin 13 → Fin 7 → F2) (T : Tensor3 (Fin 4) (Fin 7) (Fin 7))
    (hT : ∀ i j k,∑ t,q t i*(a t j*b t k)=T i j k)
    (du dv : Fin 13 → ℕ)
    (U : ∀ t,Fin (du t) → Fin 7 → F2) (V : ∀ t,Fin (dv t) → Fin 7 → F2)
    (G : Fin n → SlotMatrices)
    (ha : ∀ t,a t∈Submodule.span F2 (Set.range (U t)))
    (hb : ∀ t,b t∈Submodule.span F2 (Set.range (V t)))
    (hG : ∀ t i j,∃ p, G p=embed t (fun r s => U t i r*V t j s)) :
    ∃ w : Fin n → F2,(∀ t i j,a t i*b t j=∑ p,w p*G p t i j) ∧
      ∀ i j k,∑ p,(∑ t,q t i*G p t j k)*w p=T i j k := by
  obtain ⟨w,hw⟩ := ordinary_generator_coefficients du dv U V a b G ha hb hG
  refine ⟨w,hw,?_⟩
  intro i j k
  rw [← hT i j k]
  simp_rw [hw,mul_sum]
  rw [Finset.sum_comm]
  apply sum_congr rfl
  intro p _
  rw [Finset.sum_mul]
  apply sum_congr rfl
  intro t _
  ring

end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.ordinary_coefficient_equations
