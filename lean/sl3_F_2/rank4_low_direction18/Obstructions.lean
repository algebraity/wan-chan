import sl3_F_2.rank4_low_direction18.Normalize
import sl3_F_2.code19_tight_domain_obstruction18.Main
import sl3_F_2.code20_tight_domain_obstruction18.Main

namespace Sl3Rank.CodeNormalization
open Matrix Finset Bits
set_option maxHeartbeats 1800000

/-- Exact invertible normalization supplies all intrinsic hypotheses of the
code19 obstruction, including low-six ranks and every nonzero rank floor. -/
theorem exclude_normalized_code19 {τ : Tensor3 (Fin 8) (Fin 8) (Fin 8)}
    (hS : τ.IsSymm) (hAlt : ∀ x z,τ.form x x z=0)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=τ)
    (hFloor : ∀ x : Fin 8 → F2,x≠0 → 4≤(τ.contract1 x).rank)
    (hLow : ∀ x,D.wt1 x=6 → 6≤(τ.contract1 x).rank)
    (P Q : Matrix (Fin 8) (Fin 8) F2) (hPQ : P*Q=1) (hQP : Q*P=1)
    (e : Equiv.Perm (Fin 18))
    (hCanon : ((D.reindex e).map P P P).a=CodeTightDomains.Code19.q) : False := by
  let E := (D.reindex e).map P P P
  have hE : E.eval=τ.map P P P := by
    rw [Decomp.eval_map,Decomp.eval_reindex,hD]
  have hFirst : E.a=CodeTightDomains.Code19.q := hCanon
  have hSix : ∀ x,E.wt1 x=6 → 6≤((τ.map P P P).contract1 x).rank := by
    intro x hx
    rw [map_contract_rank P Q hQP]
    apply hLow
    rw [← reindex_weight D e (x ᵥ* P),← map_weight (D.reindex e) P x]
    exact hx
  have hListed : ∀ y∈CodeTightDomains.Code19.lowInputs,
      6≤((τ.map P P P).contract1 (vec 8 y)).rank := by
    intro y hy
    apply hSix
    change (univ.filter fun t => E.a t ⬝ᵥ vec 8 y=1).card=6
    rw [hFirst]
    exact CodeTightDomains.Code19.low_weights_checked y hy
  exact CodeTightDomains.Code19.impossible (map_isSymm hS P) (map_alternating hAlt P)
    E hE hFirst hListed (map_slice_floor hFloor P Q hPQ hQP)

/-- The same normalization discharges the code20 intrinsic hypotheses. -/
theorem exclude_normalized_code20 {τ : Tensor3 (Fin 8) (Fin 8) (Fin 8)}
    (hS : τ.IsSymm) (hAlt : ∀ x z,τ.form x x z=0)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=τ)
    (hFloor : ∀ x : Fin 8 → F2,x≠0 → 4≤(τ.contract1 x).rank)
    (hLow : ∀ x,D.wt1 x=6 → 6≤(τ.contract1 x).rank)
    (P Q : Matrix (Fin 8) (Fin 8) F2) (hPQ : P*Q=1) (hQP : Q*P=1)
    (e : Equiv.Perm (Fin 18))
    (hCanon : ((D.reindex e).map P P P).a=CodeTightDomains.Code20.q) : False := by
  let E := (D.reindex e).map P P P
  have hE : E.eval=τ.map P P P := by
    rw [Decomp.eval_map,Decomp.eval_reindex,hD]
  have hFirst : E.a=CodeTightDomains.Code20.q := hCanon
  have hSix : ∀ x,E.wt1 x=6 → 6≤((τ.map P P P).contract1 x).rank := by
    intro x hx
    rw [map_contract_rank P Q hQP]
    apply hLow
    rw [← reindex_weight D e (x ᵥ* P),← map_weight (D.reindex e) P x]
    exact hx
  have hListed : ∀ y∈CodeTightDomains.Code20.lowInputs,
      6≤((τ.map P P P).contract1 (vec 8 y)).rank := by
    intro y hy
    apply hSix
    change (univ.filter fun t => E.a t ⬝ᵥ vec 8 y=1).card=6
    rw [hFirst]
    exact CodeTightDomains.Code20.low_weights_checked y hy
  exact CodeTightDomains.Code20.impossible (map_isSymm hS P) (map_alternating hAlt P)
    E hE hFirst hListed (map_slice_floor hFloor P Q hPQ hQP)

end Sl3Rank.CodeNormalization
#print axioms Sl3Rank.CodeNormalization.exclude_normalized_code19
#print axioms Sl3Rank.CodeNormalization.exclude_normalized_code20
