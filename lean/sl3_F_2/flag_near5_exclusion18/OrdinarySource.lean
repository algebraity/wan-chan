import sl3_F_2.flag_near5_exclusion18.OrdinaryGenerators
namespace Sl3Rank.BinaryMinor
open Matrix Finset Bits CodeTightDomains
set_option maxHeartbeats 4000000

structure SourceGenerator where
  slot : Fin 13
  left : ℕ
  right : ℕ

def SourceGenerator.matrix (g : SourceGenerator) : SlotMatrices :=
  embed g.slot (fun i j => vec 7 g.left i*vec 7 g.right j)

theorem list_span_eq_range (B : List ℕ) :
    spanL 7 B=Submodule.span F2 (Set.range (fun i : Fin B.length => vec 7 (B.get i))) := by
  unfold spanL
  apply congrArg (Submodule.span F2)
  ext v
  constructor
  · rintro ⟨b,hb,rfl⟩
    obtain ⟨i,hi⟩ := List.mem_iff_get.1 hb
    exact ⟨i,congrArg (vec 7) hi⟩
  · rintro ⟨i,rfl⟩
    exact ⟨B.get i,List.get_mem _ _,rfl⟩

/-- Finite literal generator coverage instantiates ordinary factors in arbitrary
spanning lists; every coefficient is derived from the given actual factors. -/
theorem actual_source_coefficients {n : ℕ}
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13)
    (U V : Fin 13 → List ℕ) (G : Fin n → SourceGenerator)
    (hu : ∀ t,E.b t∈spanL 7 (U t)) (hv : ∀ t,E.c t∈spanL 7 (V t))
    (hcover : ∀ t,∀ u∈U t,∀ v∈V t,
      ∃ p,(G p).slot=t ∧ (G p).left=u ∧ (G p).right=v) :
    ∃ w : Fin n → F2,∀ t i j,E.b t i*E.c t j=∑ p,w p*(G p).matrix t i j := by
  let A (t : Fin 13) (i : Fin (U t).length) := vec 7 ((U t).get i)
  let B (t : Fin 13) (i : Fin (V t).length) := vec 7 ((V t).get i)
  have ha (t) : E.b t∈Submodule.span F2 (Set.range (A t)) := by
    simpa only [list_span_eq_range] using hu t
  have hb (t) : E.c t∈Submodule.span F2 (Set.range (B t)) := by
    simpa only [list_span_eq_range] using hv t
  apply ordinary_generator_coefficients (fun t => (U t).length) (fun t => (V t).length)
    A B E.b E.c (fun p => (G p).matrix) ha hb
  intro t i j
  obtain ⟨p,hp,hl,hr⟩ := hcover t _ (List.get_mem _ i) _ (List.get_mem _ j)
  refine ⟨p,?_⟩
  simp only [SourceGenerator.matrix,hp,hl,hr,A,B]

/-- Coefficient rows and entry readouts can be checked directly against the
literal generators rather than trusting a matrix rank or an RREF calculation. -/
theorem source_row_from_generators {n : ℕ}
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (G : Fin n → SourceGenerator)
    (w : Fin n → F2)
    (hw : ∀ t i j,E.b t i*E.c t j=∑ p,w p*(G p).matrix t i j)
    (q : Fin 13 → Fin 4 → F2) (hq : E.a=q)
    (T : Tensor3 (Fin 4) (Fin 7) (Fin 7)) (he : E.eval=T)
    (row rhs : ℕ) (k : Fin 4) (i j : Fin 7)
    (hrow : ∀ p,bitF row p.val=q (G p).slot k*(vec 7 (G p).left i*vec 7 (G p).right j))
    (hrhs : bitF rhs 0=T k i j) : rowEquation w row rhs := by
  have hc : (∑ p,(∑ t,E.a t k*(G p).matrix t i j)*w p)=T k i j := by
    have hT := congrArg (fun X : Tensor3 (Fin 4) (Fin 7) (Fin 7) => X k i j) he
    change (∑ t,E.a t k*E.b t i*E.c t j)=T k i j at hT
    rw [← hT]
    simp_rw [mul_assoc,hw,mul_sum]
    rw [Finset.sum_comm]
    apply sum_congr rfl
    intro p _
    rw [Finset.sum_mul]
    apply sum_congr rfl
    intro t _
    ring
  unfold rowEquation
  rw [hrhs,← hc]
  apply sum_congr rfl
  intro p _
  change bitF row p.val*w p=_
  rw [hrow]
  congr 1
  simp only [SourceGenerator.matrix,embed,hq]
  simp

theorem source_readout_from_generators {n : ℕ}
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (G : Fin n → SourceGenerator)
    (w : Fin n → F2)
    (hw : ∀ t i j,E.b t i*E.c t j=∑ p,w p*(G p).matrix t i j)
    (row : ℕ) (t : Fin 13) (i j : Fin 7)
    (hr : ∀ p,bitF row p.val=if (G p).slot=t then
      vec 7 (G p).left i*vec 7 (G p).right j else 0) :
    vec n row ⬝ᵥ w=E.b t i*E.c t j := by
  rw [hw]
  apply sum_congr rfl
  intro p _
  change bitF row p.val*w p=_
  rw [hr]
  simp only [SourceGenerator.matrix,embed]
  by_cases h : (G p).slot=t
  · simp only [if_pos h,if_pos h.symm]
    ring
  · simp only [if_neg h,if_neg (Ne.symm h),zero_mul,mul_zero]

end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.actual_source_coefficients
#print axioms Sl3Rank.BinaryMinor.source_row_from_generators

#print axioms Sl3Rank.BinaryMinor.source_readout_from_generators
