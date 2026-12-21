import Sl3Rank.SliceRadical
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CanonicalPencils

namespace Sl3Rank.Sl3.Sem12SevenEightPointDomains
open Matrix Finset Bits Sem12ProfileCounts
set_option maxHeartbeats 8000000
set_option maxRecDepth 200000

theorem original_profile_point_eval {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val)
    (u : ℕ) (t : Fin 12) :
    D.b (e t) ⬝ᵥ canonicalPoint u=vec 4 ((q t).val+1) ⬝ᵥ vec 4 u := by
  rw [canonicalPoint,dotProduct_sum]
  simp only [dotProduct_smul,smul_eq_mul,hq]
  unfold dotProduct vec
  exact Finset.sum_congr rfl (fun h _ => mul_comm _ _)

theorem original_tight_point_domains {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0)
    (u : ℕ) (hw : countWeight (multiplicity q) u≤(tau.contract1 (canonicalPoint u)).rank) :
    ∀ t,vec 4 ((q t).val+1) ⬝ᵥ vec 4 u=1 →
      ∀ z∈radical tau (canonicalPoint u),D.a (e t) ⬝ᵥ z=0 ∧ D.c (e t) ⬝ᵥ z=0 := by
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hwt : D.swap12.wt1 (canonicalPoint u)≤(D.swap12.eval.contract1 (canonicalPoint u)).rank := by
    rw [h12]
    change D.wt2 (canonicalPoint u)≤_
    rw [original_point_weight_eq_histogram D e Sem12SlotMinors.canonicalW q hq hout u (canonicalPoint u) rfl]
    exact hw
  intro t ht z hz
  have hactive : D.swap12.a (e t) ⬝ᵥ canonicalPoint u=1 := by
    change D.b (e t) ⬝ᵥ canonicalPoint u=1
    rw [original_profile_point_eval D e q hq u t]
    exact ht
  have hzero : D.swap12.eval.contract1 (canonicalPoint u)*ᵥ z=0 := by
    rw [h12]
    exact mem_radical.1 hz
  exact D.swap12.tight_slice _ (h12 ▸ tau_isSymm.contract1_symm _) hwt (e t) hactive z hzero

theorem original_near_point_domains {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0)
    (u : ℕ) (hw : countWeight (multiplicity q) u≤(tau.contract1 (canonicalPoint u)).rank+1) :
    (∀ t,vec 4 ((q t).val+1) ⬝ᵥ vec 4 u=1 →
      ∀ z∈radical tau (canonicalPoint u),D.a (e t) ⬝ᵥ z=0) ∨
    (∀ t,vec 4 ((q t).val+1) ⬝ᵥ vec 4 u=1 →
      ∀ z∈radical tau (canonicalPoint u),D.c (e t) ⬝ᵥ z=0) := by
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hwt : D.swap12.wt1 (canonicalPoint u)≤(D.swap12.eval.contract1 (canonicalPoint u)).rank+1 := by
    rw [h12]
    change D.wt2 (canonicalPoint u)≤_
    rw [original_point_weight_eq_histogram D e Sem12SlotMinors.canonicalW q hq hout u (canonicalPoint u) rfl]
    exact hw
  have hactive (t : Fin 12) (ht : vec 4 ((q t).val+1) ⬝ᵥ vec 4 u=1) :
      D.swap12.a (e t) ⬝ᵥ canonicalPoint u=1 := by
    change D.b (e t) ⬝ᵥ canonicalPoint u=1
    rw [original_profile_point_eval D e q hq u t]
    exact ht
  have hzero (z : Fin 8 → F2) (hz : z∈radical tau (canonicalPoint u)) :
      D.swap12.eval.contract1 (canonicalPoint u)*ᵥ z=0 := by
    rw [h12]
    exact mem_radical.1 hz
  rcases D.swap12.near_tight_slice _ (h12 ▸ tau_isSymm.contract1_symm _) hwt with hA | hC
  · exact Or.inl (fun t ht z hz => hA (e t) (hactive t ht) z (hzero z hz))
  · exact Or.inr (fun t ht z hz => hC (e t) (hactive t ht) z (hzero z hz))

end Sl3Rank.Sl3.Sem12SevenEightPointDomains
#print axioms Sl3Rank.Sl3.Sem12SevenEightPointDomains.original_profile_point_eval
#print axioms Sl3Rank.Sl3.Sem12SevenEightPointDomains.original_tight_point_domains
#print axioms Sl3Rank.Sl3.Sem12SevenEightPointDomains.original_near_point_domains
