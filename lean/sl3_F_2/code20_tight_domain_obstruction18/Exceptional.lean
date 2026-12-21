import sl3_F_2.code20_tight_domain_obstruction18.Polar

namespace Sl3Rank.CodeTightDomains.Code20
open Bits Matrix Finset
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000
set_option synthInstance.maxSize 10000

def exceptionSlot (s : Fin 2) : Fin 18 := if s=0 then 2 else 5
def isolationInput (s : Fin 2) : Fin 8 → F2 := vec 8 (if s=0 then 8 else 9)

theorem isolation_checked : ∀ s : Fin 2,
    q (exceptionSlot s) ⬝ᵥ isolationInput s=1 ∧
    ∀ t : Fin 18,(t=2 ∨ t=5) → t≠exceptionSlot s → q t ⬝ᵥ isolationInput s=0 := by
  decide +kernel

attribute [local irreducible] q v p isolationInput exceptionSlot pairPolar

theorem exceptional_polar_zero {τ : Tensor3 (Fin 8) (Fin 8) (Fin 8)}
    (hS : τ.IsSymm) (hAlt : ∀ x z,τ.form x x z=0)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=τ)
    (hA : D.a=q) (hLow : ∀ x∈lowInputs,6≤(τ.contract1 (vec 8 x)).rank)
    (s : Fin 2) (y z : Fin 8 → F2) (hy : p ⬝ᵥ y=0) (hz : p ⬝ᵥ z=0) :
    pairPolar (D.b (exceptionSlot s)) (D.c (exceptionSlot s)) y z=0 := by
  classical
  have hh := decomposition_polar hS D hD (isolationInput s) y z
  rw [hA] at hh
  have he : (∑ t,(q t ⬝ᵥ isolationInput s)*pairPolar (D.b t) (D.c t) y z)=
      pairPolar (D.b (exceptionSlot s)) (D.c (exceptionSlot s)) y z := by
    rw [Finset.sum_eq_single (exceptionSlot s)]
    · rw [(isolation_checked s).1,one_mul]
    · intro t ht hne
      by_cases h2 : t=2
      · rw [(isolation_checked s).2 t (Or.inl h2) hne,zero_mul]
      · by_cases h5 : t=5
        · rw [(isolation_checked s).2 t (Or.inr h5) hne,zero_mul]
        · rw [regular_polar_zero hS hAlt D hD hA hLow t h2 h5 y z hy hz,mul_zero]
    · intro h;exact False.elim (h (Finset.mem_univ _))
  exact he.symm.trans hh

def planeReps : List ℕ := [12,20,24,160,172,180,184]

theorem kernel_rows_checked : ∀ i : Fin 7,p ⬝ᵥ vec 8 (kernelRows.getD i 0)=0 := by decide +kernel

def exceptionalPlaneCheck (s : Fin 2) : Prop := ∀ b∈domains.getD (exceptionSlot s) [],
    ∀ c∈domains.getD (exceptionSlot s) [],
    vec 8 b≠0 → vec 8 c≠0 → vec 8 b≠vec 8 c →
    (∀ i j : Fin 7,pairPolar (vec 8 b) (vec 8 c)
      (vec 8 (kernelRows.getD i 0)) (vec 8 (kernelRows.getD j 0))=0) →
    ∃ v∈planeReps,
      (vec 8 b=0 ∨ vec 8 b=p ∨ vec 8 b=vec 8 v ∨ vec 8 b=p+vec 8 v) ∧
      (vec 8 c=0 ∨ vec 8 c=p ∨ vec 8 c=vec 8 v ∨ vec 8 c=p+vec 8 v)

def exceptionForms : List ℕ := [0,12,20,24,96,108,116,120,160,172,180,184,192,204,212,216]

theorem exceptional_domains_checked : ∀ s : Fin 2,domains.getD (exceptionSlot s) []=exceptionForms := by decide +kernel

theorem finite_plane_cover : ∀ b c : Fin 16,
    vec 8 (exceptionForms.getD b 0)≠0 → vec 8 (exceptionForms.getD c 0)≠0 →
    vec 8 (exceptionForms.getD b 0)≠vec 8 (exceptionForms.getD c 0) →
    (∀ i j : Fin 7,pairPolar (vec 8 (exceptionForms.getD b 0)) (vec 8 (exceptionForms.getD c 0))
      (vec 8 (kernelRows.getD i 0)) (vec 8 (kernelRows.getD j 0))=0) →
    ∃ k : Fin 7,
      (vec 8 (exceptionForms.getD b 0)=0 ∨ vec 8 (exceptionForms.getD b 0)=p ∨
        vec 8 (exceptionForms.getD b 0)=vec 8 (planeReps.getD k 0) ∨
        vec 8 (exceptionForms.getD b 0)=p+vec 8 (planeReps.getD k 0)) ∧
      (vec 8 (exceptionForms.getD c 0)=0 ∨ vec 8 (exceptionForms.getD c 0)=p ∨
        vec 8 (exceptionForms.getD c 0)=vec 8 (planeReps.getD k 0) ∨
        vec 8 (exceptionForms.getD c 0)=p+vec 8 (planeReps.getD k 0)) := by decide +kernel

theorem getD_eq_get (l : List ℕ) (i : Fin l.length) : l.getD i 0=l.get i := by
  rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem i.isLt]
  rfl

theorem exceptional_plane_checked : ∀ s : Fin 2,exceptionalPlaneCheck s := by
  intro s
  unfold exceptionalPlaneCheck
  intro b hb c hc hb0 hc0 hbc hpol
  rw [exceptional_domains_checked s] at hb hc
  obtain ⟨ib,hib⟩ := List.get_of_mem hb
  obtain ⟨ic,hic⟩ := List.get_of_mem hc
  have heb : exceptionForms.getD ib 0=b := (getD_eq_get _ ib).trans hib
  have hec : exceptionForms.getD ic 0=c := (getD_eq_get _ ic).trans hic
  obtain ⟨k,hkb,hkc⟩ := finite_plane_cover ib ic (by rwa [heb]) (by rwa [hec])
    (by rwa [heb,hec]) (by rwa [heb,hec])
  refine ⟨planeReps.getD k 0,?_,?_,?_⟩
  · rw [getD_eq_get planeReps k];exact List.get_mem _ _
  · simpa only [heb] using hkb
  · simpa only [hec] using hkc

theorem exceptional_plane {τ : Tensor3 (Fin 8) (Fin 8) (Fin 8)}
    (hS : τ.IsSymm) (hAlt : ∀ x z,τ.form x x z=0)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=τ)
    (hA : D.a=q) (hLow : ∀ x∈lowInputs,6≤(τ.contract1 (vec 8 x)).rank) (s : Fin 2) :
    ∃ v∈planeReps,
      (D.b (exceptionSlot s)=0 ∨ D.b (exceptionSlot s)=p ∨ D.b (exceptionSlot s)=vec 8 v ∨
        D.b (exceptionSlot s)=p+vec 8 v) ∧
      (D.c (exceptionSlot s)=0 ∨ D.c (exceptionSlot s)=p ∨ D.c (exceptionSlot s)=vec 8 v ∨
        D.c (exceptionSlot s)=p+vec 8 v) := by
  obtain ⟨⟨b,hb,heb⟩,⟨c,hc,hec⟩,hb0,hc0,hbc⟩ := tight_domains hS hAlt D hD hA hLow (exceptionSlot s)
  rw [heb] at hb0
  rw [hec] at hc0
  rw [heb,hec] at hbc
  have hpol : ∀ i j : Fin 7,pairPolar (vec 8 b) (vec 8 c)
      (vec 8 (kernelRows.getD i 0)) (vec 8 (kernelRows.getD j 0))=0 := by
    intro i j
    rw [← heb,← hec]
    exact exceptional_polar_zero hS hAlt D hD hA hLow s _ _
      (kernel_rows_checked i) (kernel_rows_checked j)
  obtain ⟨v,hv,hvb,hvc⟩ := exceptional_plane_checked s b hb c hc hb0 hc0 hbc hpol
  exact ⟨v,hv,heb ▸ hvb,hec ▸ hvc⟩

end Sl3Rank.CodeTightDomains.Code20
#print axioms Sl3Rank.CodeTightDomains.Code20.exceptional_plane
