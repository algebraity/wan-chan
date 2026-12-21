import sl3_F_2.flag_near5_line_block18.Append

namespace Sl3Rank.AltThree.FlagLine
open Matrix Finset Bits GroupProjection
set_option maxHeartbeats 2200000
set_option maxRecDepth 100000

def basisThree : Fin 3 → V3 := fun i j => if i=j then 1 else 0

def coefficientThree (a c : V3) (i : Fin 3) : F2 := if a=0 then 0 else c i

def aggregateThree {ι : Type*} [Fintype ι] (S : Finset ι) (a b c : ι → V3) (i : Fin 3) : V3 :=
  ∑ t∈S,coefficientThree (a t) (c t) i • b t

theorem line_full_sum {ι : Type*} [Fintype ι] (S : Finset ι) (a b c : ι → V3)
    (α : V3) (ha : ∀ t∈S,a t=0 ∨ a t=α) (i j k : Fin 3) :
    (∑ t∈S,a t i*b t j*c t k)=α i*aggregateThree S a b c k j := by
  have he : (∑ t∈S,a t i*b t j*c t k)=∑ t∈S,α i*(coefficientThree (a t) (c t) k*b t j) := by
    apply sum_congr rfl
    intro t ht
    by_cases hz : a t=0
    · simp [hz,coefficientThree]
    · have hh := (ha t ht).resolve_left hz
      simp only [coefficientThree,if_neg hz]
      rw [hh]
      ring
  rw [he]
  simp only [aggregateThree,Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Finset.mul_sum]

theorem basis_sum (d : Fin 3 → V3) (α : V3) (i j k : Fin 3) :
    (∑ l : Fin 3,d l i*α j*basisThree l k)=d k i*α j := by
  simp [basisThree,mul_ite]

theorem basis_distinct : basisThree 0≠0 ∧ basisThree 1≠0 ∧ basisThree 0≠basisThree 1 := by decide +kernel

theorem three_extra_impossible {n : ℕ} (hn : n≤5) (a b c : Fin n → V3) (d : Fin 3 → V3)
    (α : V3) (hα : α≠0)
    (hAlt : altSpace≤productSpan (Fin.append a (fun _ : Fin 3 => α)) (Fin.append c basisThree))
    (hB : Module.finrank F2 (Submodule.span F2 (Set.range b))=3)
    (hzero : (Decomp.mk (Fin.append b d) (Fin.append a (fun _ : Fin 3 => α))
      (Fin.append c basisThree)).eval=0) : False := by
  let A := Fin.append a (fun _ : Fin 3 => α)
  let B := Fin.append b d
  let C := Fin.append c basisThree
  let E : Decomp (Fin 3) (Fin 3) (Fin 3) (n+3) := ⟨B,A,C⟩
  have hAlt' : altSpace≤productSpan A C := hAlt
  have hu := slot_pair_rank_bound (fun t => productVector (A t) (C t)) B
    (append_span_three b d hB) (zero_pair E hzero)
  have hl := productSpan_dim_ge_five A C hAlt'
  have hP : Module.finrank F2 (productSpan A C)=5 := by
    change Module.finrank F2 (productSpan A C)+3≤n+3 at hu
    omega
  let u : Fin (n+3) := Fin.natAdd n (0 : Fin 3)
  let v : Fin (n+3) := Fin.natAdd n (1 : Fin 3)
  have huA : A u=α := Fin.append_right _ _ _
  have hvA : A v=α := Fin.append_right _ _ _
  have huC : C u=basisThree 0 := Fin.append_right _ _ _
  have hvC : C v=basisThree 1 := Fin.append_right _ _ _
  have hh := rank_five_common_left A C hAlt' hP u v (by rwa [huA])
    (by rw [huC];exact basis_distinct.1) (by rw [hvC];exact basis_distinct.2.1) (huA.trans hvA.symm)
  exact basis_distinct.2.2 (huC.symm.trans (hh.trans hvC))

end Sl3Rank.AltThree.FlagLine
#print axioms Sl3Rank.AltThree.FlagLine.three_extra_impossible
