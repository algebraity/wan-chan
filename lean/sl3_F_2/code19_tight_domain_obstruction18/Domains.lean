import sl3_F_2.code19_tight_domain_obstruction18.DomainsData
import sl3_F_2.code19_tight_domain_obstruction18.Tight

namespace Sl3Rank.CodeTightDomains.Code19
open Bits Matrix Finset
set_option maxHeartbeats 1600000

/-- The hypotheses are intrinsic to canonical code coordinates. No physical
orientation, original minimality, or opposite-factor distinctness is assumed. -/
theorem tight_domains {τ : Tensor3 (Fin 8) (Fin 8) (Fin 8)}
    (hS : τ.IsSymm) (hAlt : ∀ x z,τ.form x x z=0)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=τ)
    (hA : D.a=q) (hLow : ∀ y∈lowInputs,6≤(τ.contract1 (vec 8 y)).rank)
    (t : Fin 18) :
    (D.b t=0 ∨ D.b t=p ∨ D.b t=v t ∨ D.b t=p+v t) ∧
    (D.c t=0 ∨ D.c t=p ∨ D.c t=v t ∨ D.c t=p+v t) ∧
    D.b t≠0 ∧ D.c t≠0 ∧ D.b t≠D.c t := by
  classical
  have hw : ∀ y∈lowInputs,D.wt1 (vec 8 y)≤(τ.contract1 (vec 8 y)).rank := by
    intro y hy
    have he : D.wt1 (vec 8 y)=6 := by
      change (univ.filter fun s => D.a s ⬝ᵥ vec 8 y=1).card=6
      rw [hA];exact low_weights_checked y hy
    rw [he];exact hLow y hy
  have hz : ∀ y∈lowInputs,q t ⬝ᵥ vec 8 y=1 →
      D.b t ⬝ᵥ vec 8 y=0 ∧ D.c t ⬝ᵥ vec 8 y=0 := by
    intro y hy ht
    have hsymm : (D.eval.contract1 (vec 8 y))ᵀ=D.eval.contract1 (vec 8 y) := by
      rw [hD];exact hS.contract1_symm _
    have hr : D.eval.contract1 (vec 8 y)*ᵥvec 8 y=0 := by
      rw [hD];exact mem_radical.1 (self_mem_radical hS hAlt _)
    exact D.tight_slice _ hsymm (by rw [hD];exact hw y hy) t (by rw [hA];exact ht) _ hr
  have hb : D.b t=0 ∨ D.b t=p ∨ D.b t=v t ∨ D.b t=p+v t := by
    obtain ⟨u,hu,heu⟩ := Sl3.exists_vec 8 (D.b t)
    have hh := domain_checked t (⟨u,hu⟩ : Fin 256) (by
      intro y hy ht;rw [heu];exact (hz y hy ht).1)
    simpa only [heu] using hh
  have hc : D.c t=0 ∨ D.c t=p ∨ D.c t=v t ∨ D.c t=p+v t := by
    obtain ⟨u,hu,heu⟩ := Sl3.exists_vec 8 (D.c t)
    have hh := domain_checked t (⟨u,hu⟩ : Fin 256) (by
      intro y hy ht;rw [heu];exact (hz y hy ht).2)
    simpa only [heu] using hh
  obtain ⟨y,hy,ht⟩ := active_witness_checked t
  exact ⟨hb,hc,D.tight_active_pair hS hAlt hD _ (hw y hy) t (by rw [hA];exact ht)⟩

end Sl3Rank.CodeTightDomains.Code19
#print axioms Sl3Rank.CodeTightDomains.Code19.tight_domains
