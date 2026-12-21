import Sl3Rank.Finite

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits
set_option maxHeartbeats 4000000

theorem exists_nonzero_profile (u : Fin 4 → F2) (hu : u≠0) :
    ∃ q : Fin 15,vec 4 (q.val+1)=u := by
  obtain ⟨code,hcode,hvec⟩ := exists_vec 4 u
  have hnonzero : code≠0 := by
    intro hz
    subst code
    exact hu (hvec.symm.trans (vec_zero 4))
  have hlt : code<16 := by simpa using hcode
  refine ⟨⟨code-1,by omega⟩,?_⟩
  have he : code-1+1=code := by omega
  simpa only [he] using hvec

def multiplicity (q : Fin 12 → Fin 15) (j : Fin 15) : ℕ :=
  (univ.filter fun t => q t=j).card

theorem fiber_card (q : Fin 12 → Fin 15) (S : Finset (Fin 15)) :
    (univ.filter fun t => q t∈S).card=∑ j∈S,multiplicity q j := by
  exact (Finset.sum_card_fiberwise_eq_card_filter univ S q).symm

theorem total_multiplicity (q : Fin 12 → Fin 15) : ∑ j,multiplicity q j=12 := by
  have hh := fiber_card q univ
  simpa using hh.symm

def typeSet (z : ℕ) : Finset (Fin 15) :=
  univ.filter fun j => vec 4 (j.val+1) ⬝ᵥ vec 4 z=1

def countWeight (n : Fin 15 → ℕ) (z : ℕ) : ℕ := ∑ j∈typeSet z,n j

/-- Encode the actual nonzero restrictions of the same original selected
middle factors. A profile index denotes the nonzero code `index+1`. -/
theorem exists_original_profiles {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (W : Fin 4 → Fin 8 → F2)
    (hlive : ∀ t,(fun h => D.b (e t) ⬝ᵥ W h)≠0) :
    ∃ q : Fin 12 → Fin 15,∀ t h,D.b (e t) ⬝ᵥ W h=bitF ((q t).val+1) h.val := by
  choose q hq using fun t => exists_nonzero_profile (fun h => D.b (e t) ⬝ᵥ W h) (hlive t)
  exact ⟨q,fun t h => (congrFun (hq t) h).symm⟩

/-- Original outside factors annihilating the physical four-space contribute
zero to every point in it; all original selected full factors are retained. -/
theorem original_point_weight_eq_histogram {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (W : Fin 4 → Fin 8 → F2) (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ W h=bitF ((q t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ W h=0)
    (z : ℕ) (y : Fin 8 → F2) (hy : y=∑ h : Fin 4,(vec 4 z h) • W h) :
    D.wt2 y=countWeight (multiplicity q) z := by
  classical
  have heval (t : Fin 12) : D.b (e t) ⬝ᵥ y=vec 4 ((q t).val+1) ⬝ᵥ vec 4 z := by
    rw [hy,dotProduct_sum]
    simp only [dotProduct_smul,smul_eq_mul,hq]
    unfold dotProduct vec
    exact Finset.sum_congr rfl (fun h _ => mul_comm _ _)
  have houtPoint (j : Fin r) (hj : j∉Set.range e) : D.b j ⬝ᵥ y=0 := by
    rw [hy,dotProduct_sum]
    simp only [dotProduct_smul,smul_eq_mul]
    apply Finset.sum_eq_zero
    intro h hh
    rw [hout j hj h,mul_zero]
  have himage : (univ.filter fun j => D.b j ⬝ᵥ y=1)=
      (univ.filter fun t => q t∈typeSet z).image e := by
    ext j
    simp only [Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_image]
    constructor
    · intro hj
      have hrange : j∈Set.range e := by
        by_contra hn
        exact one_ne_zero (hj.symm.trans (houtPoint j hn))
      obtain ⟨t,rfl⟩ := hrange
      refine ⟨t,?_,rfl⟩
      simp only [typeSet,Finset.mem_filter,Finset.mem_univ,true_and]
      exact (heval t).symm.trans hj
    · rintro ⟨t,ht,rfl⟩
      have hh : vec 4 ((q t).val+1) ⬝ᵥ vec 4 z=1 := by
        simpa only [typeSet,Finset.mem_filter,Finset.mem_univ,true_and] using ht
      exact (heval t).trans hh
  calc
    D.wt2 y=((univ.filter fun t => q t∈typeSet z).image e).card := by
      change (univ.filter fun j => D.b j ⬝ᵥ y=1).card=_
      rw [himage]
    _=(univ.filter fun t => q t∈typeSet z).card :=
      Finset.card_image_iff.2 (fun _ _ _ _ h => e.injective h)
    _=countWeight (multiplicity q) z := fiber_card q (typeSet z)

/-- A complete original-family histogram interface. The same selected slots,
all original full lifts and every original outside middle factor are retained. -/
theorem exists_original_histogram {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (W : Fin 4 → Fin 8 → F2)
    (hlive : ∀ t,(fun h => D.b (e t) ⬝ᵥ W h)≠0)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ W h=0) :
    ∃ q : Fin 12 → Fin 15,
      (∀ t h,D.b (e t) ⬝ᵥ W h=bitF ((q t).val+1) h.val) ∧
      (∑ j,multiplicity q j=12) ∧
      ∀ (z : ℕ) (y : Fin 8 → F2),
        y=∑ h : Fin 4,(vec 4 z h) • W h → D.wt2 y=countWeight (multiplicity q) z := by
  obtain ⟨q,hq⟩ := exists_original_profiles D e W hlive
  exact ⟨q,hq,total_multiplicity q,fun z y hy =>
    original_point_weight_eq_histogram D e W q hq hout z y hy⟩

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.exists_nonzero_profile
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.fiber_card
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.total_multiplicity
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.exists_original_profiles
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.original_point_weight_eq_histogram
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.exists_original_histogram
