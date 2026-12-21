import Sl3Rank.LowerBound

namespace Sl3Rank.Sl3.OffsetZeroSixRankFive
open Matrix Finset Bits
set_option maxHeartbeats 3000000

structure PhysicalWitness where
  x : ℕ
  t : ℕ
  y : ℕ
  w : ℕ
  f : ℕ
  basisL : Fin 5 → ℕ

def PhysicalWitness.firstPlane (p : PhysicalWitness) : Submodule F2 (Fin 8 → F2) :=
  Submodule.span F2 (Set.range fun j => vec 8 (p.basisL j))

def PhysicalWitness.ready (p : PhysicalWitness) : Prop :=
  vec 8 p.y=vec 8 p.x+vec 8 p.t ∧
  tau.contract1 (vec 8 p.x)*ᵥvec 8 p.y=0 ∧
  (∀ j : Fin 5,vec 8 (p.basisL j) ⬝ᵥ vec 8 p.f=0) ∧
  tau.form (vec 8 p.y) (vec 8 p.w) (vec 8 p.f)=1

/-- A positive physical witness excludes an original full-factor cover in
which all possible surviving first factors lie in its annihilated plane. -/
theorem physical_witness_original_cover_impossible {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (p : PhysicalWitness) (hp : p.ready)
    (hcover : ∀ u,
      (∀ z : Fin 8 → F2,z∈radical tau (vec 8 p.x) → D.b u ⬝ᵥ z=0) ∨
      D.b u ⬝ᵥ vec 8 p.x=D.b u ⬝ᵥ vec 8 p.t ∨ D.a u∈p.firstPlane) : False := by
  have hAnn : ∀ a : Fin 8 → F2,a∈p.firstPlane → a ⬝ᵥ vec 8 p.f=0 := by
    intro a ha
    induction ha using Submodule.span_induction with
    | mem a ha => obtain ⟨j,rfl⟩ := ha;exact hp.2.2.1 j
    | zero => simp
    | add a b _ _ ha hb => simp only [add_dotProduct,ha,hb,zero_add]
    | smul c a _ ha => simp only [smul_dotProduct,ha,smul_zero]
  have hterm : ∀ u,D.b u ⬝ᵥ vec 8 p.y=0 ∨ D.a u ⬝ᵥ vec 8 p.f=0 := by
    intro u
    rcases hcover u with hi | hk | hl
    · exact Or.inl (hi (vec 8 p.y) (mem_radical.2 hp.2.1))
    · left
      rw [hp.1,dotProduct_add,hk,F2.add_self]
    · exact Or.inr (hAnn (D.a u) hl)
  have hzero : D.eval.form (vec 8 p.f) (vec 8 p.y) (vec 8 p.w)=0 := by
    rw [D.form_eval]
    apply Finset.sum_eq_zero
    intro u hu
    rcases hterm u with hb | ha
    · rw [hb,mul_zero,zero_mul]
    · rw [ha,zero_mul,zero_mul]
  have hpositive : D.eval.form (vec 8 p.f) (vec 8 p.y) (vec 8 p.w)=1 := by
    rw [hD,tau_isSymm.form_swap12,tau_isSymm.form_swap23]
    exact hp.2.2.2
  exact zero_ne_one (hzero.symm.trans hpositive)

end Sl3Rank.Sl3.OffsetZeroSixRankFive
#print axioms Sl3Rank.Sl3.OffsetZeroSixRankFive.physical_witness_original_cover_impossible
