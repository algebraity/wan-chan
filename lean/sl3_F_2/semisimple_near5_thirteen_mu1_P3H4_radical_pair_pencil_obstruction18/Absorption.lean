import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18.ZeroSlices

namespace Sl3Rank.Decomp
open Matrix Finset
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000
variable {ι₁ ι₂ ι₃ : Type*} [Fintype ι₁] [Fintype ι₂] [Fintype ι₃] {r : ℕ}

noncomputable def absorbMiddle (D : Decomp ι₁ ι₂ ι₃ r) (h : Fin r → F2) (k : Fin r) :
    Decomp ι₁ ι₂ ι₃ ((univ : Finset (Fin r)).erase k).card :=
  let U := (univ : Finset (Fin r)).erase k
  let e := U.equivFin
  ⟨fun t => D.a (e.symm t),
   fun t => D.b (e.symm t)+h (e.symm t) • D.b k,
   fun t => D.c (e.symm t)⟩

omit [Fintype ι₁] [Fintype ι₂] [Fintype ι₃] in
/-- Exact full ordinary absorption, preserving the original first and third
factors at every retained slot. The sole removed index is k. -/
theorem absorbMiddle_eval (D : Decomp ι₁ ι₂ ι₃ r) (h : Fin r → F2) (k : Fin r)
    (hk : h k=1) (hrel : ∀ i l,∑ t,h t*D.a t i*D.c t l=0) :
    (D.absorbMiddle h k).eval=D.eval := by
  classical
  let U := (univ : Finset (Fin r)).erase k
  let e := U.equivFin
  have heval : (D.absorbMiddle h k).eval=
      fun i j l => ∑ t∈U,D.a t i*(D.b t j+h t*D.b k j)*D.c t l := by
    funext i j l
    simp only [absorbMiddle,Decomp.eval,Pi.add_apply,Pi.smul_apply,smul_eq_mul]
    rw [← Finset.sum_coe_sort U]
    exact Fintype.sum_equiv e.symm _ _ (fun _ => rfl)
  rw [heval]
  funext i j l
  have hpair : (∑ t∈U,h t*D.a t i*D.c t l)=D.a k i*D.c k l := by
    have hh := Finset.add_sum_erase (univ : Finset (Fin r))
      (fun t => h t*D.a t i*D.c t l) (mem_univ k)
    rw [hrel i l,hk,one_mul] at hh
    have hneg : (∑ t∈U,h t*D.a t i*D.c t l)=-(D.a k i*D.c k l) := by
      apply eq_neg_iff_add_eq_zero.2
      simpa only [U,add_comm] using hh
    rw [hneg,F2.neg_eq]
  change (∑ t∈U,D.a t i*(D.b t j+h t*D.b k j)*D.c t l)=
    ∑ t,D.a t i*D.b t j*D.c t l
  calc
    _ = (∑ t∈U,D.a t i*D.b t j*D.c t l)+
          D.b k j*(∑ t∈U,h t*D.a t i*D.c t l) := by
      rw [Finset.mul_sum,← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro t ht
      ring
    _ = D.a k i*D.b k j*D.c k l+(∑ t∈U,D.a t i*D.b t j*D.c t l) := by
      rw [hpair]
      ring
    _ = _ := Finset.add_sum_erase (univ : Finset (Fin r))
      (fun t => D.a t i*D.b t j*D.c t l) (mem_univ k)

/-- After absorption reaches an actual minimal expression, a zero third
slice forces the original third evaluation to vanish at every retained
original slot. The changed middle factors are never identified with their
pre-absorption values. -/
theorem original_third_vanish_off_absorbed_slot (D : Decomp ι₁ ι₂ ι₃ r)
    (h : Fin r → F2) (k : Fin r) (hk : h k=1)
    (hrel : ∀ i l,∑ t,h t*D.a t i*D.c t l=0)
    (hmin : r-1≤D.eval.rank) (z : ι₃ → F2) (hz : D.eval.contract3 z=0) :
    ∀ t,t≠k → D.c t ⬝ᵥ z=0 := by
  classical
  let U := (univ : Finset (Fin r)).erase k
  let e := U.equivFin
  let E := D.absorbMiddle h k
  have he : E.eval=D.eval := D.absorbMiddle_eval h k hk hrel
  have hc : U.card=r-1 := by simp [U]
  have hm : U.card≤E.eval.rank := by rw [he,hc];exact hmin
  have hs : E.eval.contract3 z=0 := by rw [he];exact hz
  have hv := E.third_factors_vanish_of_zero_contraction_of_minimal hm z hs
  intro t htk
  have ht : t∈U := mem_erase.2 ⟨htk,mem_univ _⟩
  have hh := hv (e ⟨t,ht⟩)
  simpa only [E,absorbMiddle,e,U,Equiv.symm_apply_apply] using hh

theorem original_first_zero_of_supported_zero_third_slice (D : Decomp ι₁ ι₂ ι₃ r)
    (z : ι₃ → F2) (hz : D.eval.contract3 z=0) (k : Fin r)
    (hk : D.c k ⬝ᵥ z≠0) (hrest : ∀ t,t≠k → D.c t ⬝ᵥ z=0)
    (hb : D.b k≠0) : D.a k=0 := by
  classical
  have hk1 : D.c k ⬝ᵥ z=1 := by
    rcases F2.eq_zero_or_eq_one (D.c k ⬝ᵥ z) with h | h
    · exact False.elim (hk h)
    · exact h
  have hsum : (∑ t,(D.c t ⬝ᵥ z) • Matrix.vecMulVec (D.a t) (D.b t))=0 := by
    rw [← D.contract3_eval z]
    exact hz
  have he : (∑ t,(D.c t ⬝ᵥ z) • Matrix.vecMulVec (D.a t) (D.b t))=
      (D.c k ⬝ᵥ z) • Matrix.vecMulVec (D.a k) (D.b k) := by
    apply Finset.sum_eq_single k
    · intro t ht htk
      rw [hrest t htk,zero_smul]
    · simp
  rw [he,hk1,one_smul] at hsum
  have hbnonzero : ∃ j,D.b k j≠0 := by
    by_contra hn
    push Not at hn
    apply hb
    funext j
    exact hn j
  obtain ⟨j,hj⟩ := hbnonzero
  funext i
  have hh := congrArg (fun M => M i j) hsum
  change D.a k i*D.b k j=0 at hh
  exact (mul_eq_zero.1 hh).resolve_right hj

theorem relation_vanish_off_absorbed_zero_first_slot (D : Decomp ι₁ ι₂ ι₃ r)
    (h : Fin r → F2) (k : Fin r) (hk : h k=1)
    (hrel : ∀ i l,∑ t,h t*D.a t i*D.c t l=0)
    (hmin : r-1≤D.eval.rank) (ha : D.a k=0) : ∀ t,t≠k → h t=0 := by
  classical
  let U := (univ : Finset (Fin r)).erase k
  let e := U.equivFin
  let E := D.absorbMiddle h k
  have he : E.eval=D.eval := D.absorbMiddle_eval h k hk hrel
  have hc : U.card=r-1 := by simp [U]
  have hm : U.card≤E.eval.rank := by rw [he,hc];exact hmin
  have hcoords : ∀ i l,∑ t∈U,h t*D.a t i*D.c t l=0 := by
    intro i l
    have hh := Finset.add_sum_erase (univ : Finset (Fin r))
      (fun t => h t*D.a t i*D.c t l) (mem_univ k)
    simpa only [ha,Pi.zero_apply,mul_zero,zero_mul,zero_add,hrel i l] using hh
  have hmatrix : (∑ t : Fin U.card,h (e.symm t) • Matrix.vecMulVec (E.a t) (E.c t))=0 := by
    ext i l
    simp only [Matrix.sum_apply,Matrix.smul_apply,Matrix.vecMulVec_apply,smul_eq_mul]
    change (∑ t : Fin U.card,h (e.symm t)*(D.a (e.symm t) i*D.c (e.symm t) l))=0
    have heq : (∑ t : Fin U.card,h (e.symm t)*(D.a (e.symm t) i*D.c (e.symm t) l))=
        ∑ t∈U,h t*(D.a t i*D.c t l) := by
      rw [← Finset.sum_coe_sort U]
      exact Fintype.sum_equiv e.symm _ _ (fun _ => rfl)
    rw [heq]
    simpa only [mul_assoc] using hcoords i l
  have hv := (Fintype.linearIndependent_iff.1 (E.pair13Columns_linearIndependent_of_le_rank hm))
    (fun t => h (e.symm t)) hmatrix
  intro t htk
  have ht : t∈U := mem_erase.2 ⟨htk,mem_univ _⟩
  have hh := hv (e ⟨t,ht⟩)
  simpa only [Equiv.symm_apply_apply] using hh

/-- The abstract two-radical minimality core: an expression with one term
more than its known rank lower bound, and nonzero middle/third words on
zero slices, has both words supported on the same original zero-first slot.
This is a statement about all original full factors and their actual inputs. -/
theorem two_zero_slices_force_common_single_slot (D : Decomp ι₁ ι₂ ι₃ r)
    (hmin : r-1≤D.eval.rank) (x : ι₂ → F2) (z : ι₃ → F2)
    (hx : D.eval.contract2 x=0) (hz : D.eval.contract3 z=0)
    (hBx : ∃ t,D.b t ⬝ᵥ x≠0) (hCz : ∃ t,D.c t ⬝ᵥ z≠0) :
    ∃ k,D.a k=0 ∧ D.b k ⬝ᵥ x=1 ∧ D.c k ⬝ᵥ z=1 ∧
      ∀ t,t≠k → D.b t ⬝ᵥ x=0 ∧ D.c t ⬝ᵥ z=0 := by
  classical
  let h : Fin r → F2 := fun t => D.b t ⬝ᵥ x
  obtain ⟨k,hk0⟩ := hBx
  have hk : h k=1 := by
    rcases F2.eq_zero_or_eq_one (D.b k ⬝ᵥ x) with h0 | h1
    · exact False.elim (hk0 h0)
    · exact h1
  have hrel : ∀ i l,∑ t,h t*D.a t i*D.c t l=0 := by
    have hh := D.swap12.contract1_eval x
    rw [Decomp.eval_swap12] at hh
    change D.eval.contract2 x=∑ t,(D.b t ⬝ᵥ x) • Matrix.vecMulVec (D.a t) (D.c t) at hh
    rw [hx] at hh
    intro i l
    have hc := congrArg (fun M => M i l) hh.symm
    simpa only [Matrix.sum_apply,Matrix.smul_apply,Matrix.vecMulVec_apply,smul_eq_mul,
      Matrix.zero_apply,mul_assoc,h] using hc
  have hv := D.original_third_vanish_off_absorbed_slot h k hk hrel hmin z hz
  obtain ⟨j,hj⟩ := hCz
  have hjk : j=k := by
    by_contra hne
    exact hj (hv j hne)
  have hgamma : D.c k ⬝ᵥ z≠0 := by simpa only [hjk] using hj
  have hb : D.b k≠0 := by
    intro hb0
    exact hk0 (by rw [hb0];simp)
  have ha := D.original_first_zero_of_supported_zero_third_slice z hz k hgamma hv hb
  have hw := D.relation_vanish_off_absorbed_zero_first_slot h k hk hrel hmin ha
  have hgamma1 : D.c k ⬝ᵥ z=1 := by
    rcases F2.eq_zero_or_eq_one (D.c k ⬝ᵥ z) with h0 | h1
    · exact False.elim (hgamma h0)
    · exact h1
  exact ⟨k,ha,hk,hgamma1,fun t htk => ⟨hw t htk,hv t htk⟩⟩

end Sl3Rank.Decomp
#print axioms Sl3Rank.Decomp.absorbMiddle_eval
#print axioms Sl3Rank.Decomp.original_third_vanish_off_absorbed_slot
#print axioms Sl3Rank.Decomp.two_zero_slices_force_common_single_slot
