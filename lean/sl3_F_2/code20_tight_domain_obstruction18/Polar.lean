import sl3_F_2.code20_tight_domain_obstruction18.Domains
import sl3_F_2.code19_tight_domain_obstruction18.Pairs

namespace Sl3Rank.CodeTightDomains
open Matrix Finset
set_option maxHeartbeats 1800000

def pairPolar {ι : Type*} [Fintype ι] (b c y z : ι → F2) : F2 :=
  (b ⬝ᵥ y)*(c ⬝ᵥ z)+(b ⬝ᵥ z)*(c ⬝ᵥ y)

theorem plane_pair_polar_zero {ι : Type*} [Fintype ι] (p v b c y z : ι → F2)
    (hb : b=0 ∨ b=p ∨ b=v ∨ b=p+v)
    (hc : c=0 ∨ c=p ∨ c=v ∨ c=p+v)
    (hy : p ⬝ᵥ y=0) (hz : p ⬝ᵥ z=0) : pairPolar b c y z=0 := by
  rcases hb with rfl | rfl | rfl | rfl <;>
    rcases hc with rfl | rfl | rfl | rfl <;>
    simp [pairPolar,add_dotProduct,hy,hz,mul_comm,F2.add_self]

theorem decomposition_polar {ι : Type*} [Fintype ι] {r : ℕ}
    {τ : Tensor3 ι ι ι} (hS : τ.IsSymm) (D : Decomp ι ι ι r) (hD : D.eval=τ)
    (x y z : ι → F2) : ∑ t,(D.a t ⬝ᵥ x)*pairPolar (D.b t) (D.c t) y z=0 := by
  classical
  have hh : τ.form x y z+τ.form x z y=0 := by
    rw [hS.form_swap23,F2.add_self]
  rw [← hD,D.form_eval,D.form_eval,← Finset.sum_add_distrib] at hh
  simpa [pairPolar,mul_add,mul_assoc] using hh

end Sl3Rank.CodeTightDomains

namespace Sl3Rank.CodeTightDomains.Code20
open Bits Matrix Finset
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

def secondForms : List ℕ := [138,134,172,50,62,172,187,27,15,175,177,169,165,189,53,141,149,45]
def v (t : Fin 18) : Fin 8 → F2 := vec 8 (secondForms.getD t 0)

theorem regular_domains_checked : ∀ t : Fin 18,t≠2 → t≠5 →
    ∀ u∈domains.getD t [],vec 8 u=0 ∨ vec 8 u=p ∨ vec 8 u=v t ∨ vec 8 u=p+v t := by
  decide +kernel

theorem regular_polar_zero {τ : Tensor3 (Fin 8) (Fin 8) (Fin 8)}
    (hS : τ.IsSymm) (hAlt : ∀ x z,τ.form x x z=0)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=τ)
    (hA : D.a=q) (hLow : ∀ x∈lowInputs,6≤(τ.contract1 (vec 8 x)).rank)
    (t : Fin 18) (h2 : t≠2) (h5 : t≠5) (y z : Fin 8 → F2)
    (hy : p ⬝ᵥ y=0) (hz : p ⬝ᵥ z=0) : pairPolar (D.b t) (D.c t) y z=0 := by
  obtain ⟨⟨b,hb,heb⟩,⟨c,hc,hec⟩,hb0,hc0,hbc⟩ := tight_domains hS hAlt D hD hA hLow t
  exact plane_pair_polar_zero p (v t) _ _ y z
    (heb ▸ regular_domains_checked t h2 h5 b hb)
    (hec ▸ regular_domains_checked t h2 h5 c hc) hy hz

end Sl3Rank.CodeTightDomains.Code20
