import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Leaves.Basic

namespace Sl3Rank.Sl3.FlagFour.Finite.Leaves
open Matrix Finset Bits Sl3Rank.AltThree
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

/-- The checked 512-vector kernel cover applies to an arbitrary binary row. -/
theorem kernel_row (p : KernelCertificate) (ms : List ℕ) (hp : p.good ms)
    (v : V9) (hv : ∀ j : Fin 9,∑ t : Fin 9,vec 9 (ms.getD t.val 0) j*v t=0) :
    ∀ t : Fin 9,v t=∑ k : Fin 3,v (kernelFree p k)*kernelVector p k t := by
  obtain ⟨s,hs,rfl⟩ := Sl3.exists_vec 9 v
  exact hp.2.2.2.1 ⟨s,hs⟩ hv

/-- Each of the three opposite coordinate rows is covered simultaneously by
one nine-bit coefficient array. No rank or orientation premise is assumed. -/
theorem candidate_exists (p : KernelCertificate) (ms : List ℕ) (hp : p.good ms)
    (b : Fin 9 → V3)
    (hb : ∀ i : Fin 9,∀ j : Fin 3,∑ t : Fin 9,vec 9 (ms.getD t.val 0) i*b t j=0) :
    ∃ q : Fin 512,kernelCandidate p q=b := by
  let coeff : V9 := fun i => b (kernelFree p (Fin.ofNat 3 (i.val%3))) (Fin.ofNat 3 (i.val/3))
  obtain ⟨q,hq,he⟩ := Sl3.exists_vec 9 coeff
  have hc (j k : Fin 3) : vec 9 q (Fin.ofNat 9 (3*j.val+k.val))=b (kernelFree p k) j := by
    rw [he]
    fin_cases j <;> fin_cases k <;> rfl
  refine ⟨⟨q,hq⟩,?_⟩
  funext t j
  change (∑ k : Fin 3,vec 9 q (Fin.ofNat 9 (3*j.val+k.val))*kernelVector p k t)=b t j
  calc
    _ = ∑ k : Fin 3,b (kernelFree p k) j*kernelVector p k t := by
      apply sum_congr rfl
      intro k _
      rw [hc]
    _ = b t j := (kernel_row p ms hp (fun t => b t j) (fun i => hb i j) t).symm

def dotNine (d : V9) : V9 →ₗ[F2] F2 where
  toFun v := d ⬝ᵥ v
  map_add' v w := by simp [dotProduct,mul_add,Finset.sum_add_distrib]
  map_smul' a v := by simp [dotProduct,Finset.mul_sum,mul_left_comm]

/-- A single scalar separator excludes containment of the required Alt3 slice. -/
theorem separated_pair_impossible (a b : Fin 9 → V3) (hAlt : altSpace≤productSpan a b)
    (target dual : ℕ) (ht : target∈altCodes) (hd : vec 9 dual ⬝ᵥ vec 9 target=1)
    (hz : ∀ t : Fin 9,vec 9 dual ⬝ᵥ productVector (a t) (b t)=0) : False := by
  have hker : productSpan a b≤LinearMap.ker (dotNine (vec 9 dual)) := by
    apply Submodule.span_le.2
    rintro v ⟨t,rfl⟩
    exact hz t
  have h := hker (hAlt (vec_mem_spanL ht))
  change vec 9 dual ⬝ᵥ vec 9 target=0 at h
  rw [hd] at h
  exact one_ne_zero h

/-- Complete coordinate-row coverage plus a checked dual for every possible
opposite family excludes both required pair spaces. -/
theorem kernel_impossible (p : KernelCertificate) (ms : List ℕ) (hp : p.good ms)
    (b : Fin 9 → V3)
    (hb : ∀ i : Fin 9,∀ j : Fin 3,∑ t : Fin 9,vec 9 (ms.getD t.val 0) i*b t j=0)
    (hAB : altSpace≤productSpan (left ms) b) (hBC : altSpace≤productSpan b (right ms)) : False := by
  obtain ⟨q,hq⟩ := candidate_exists p ms hp b hb
  let h := p.duals.getD q.val ⟨true,0,0⟩
  have hd := hp.2.2.2.2 q
  change h.target∈altCodes ∧ vec 9 h.dual ⬝ᵥ vec 9 h.target=1 ∧
    ∀ t : Fin 9,vec 9 h.dual ⬝ᵥ
      (if h.ab then productVector (left ms t) (kernelCandidate p q t)
       else productVector (kernelCandidate p q t) (right ms t))=0 at hd
  cases hab : h.ab
  · apply separated_pair_impossible b (right ms) hBC h.target h.dual hd.1 hd.2.1
    intro t
    simpa only [hab,Bool.false_eq_true,ite_false,hq] using hd.2.2 t
  · apply separated_pair_impossible (left ms) b hAB h.target h.dual hd.1 hd.2.1
    intro t
    simpa only [hab,ite_true,hq] using hd.2.2 t

end Sl3Rank.Sl3.FlagFour.Finite.Leaves
#print axioms Sl3Rank.Sl3.FlagFour.Finite.Leaves.kernel_impossible
