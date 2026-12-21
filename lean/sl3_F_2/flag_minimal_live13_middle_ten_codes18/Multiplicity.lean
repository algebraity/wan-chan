import sl3_F_2.flag_minimal_live13_middle_ten_codes18.Weights

namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

noncomputable def multiplicity (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (q : Fin 16) : ℕ :=
  (univ.filter fun t => E.a t=vec 4 q.val).card

theorem vec4_eq_iff (q r : Fin 16) : vec 4 q.val=vec 4 r.val ↔ q=r := by
  constructor
  · intro h
    exact Fin.ext (vec_injective_lt q.isLt r.isLt h)
  · rintro rfl
    rfl

/-- The full binary histogram is exhaustive; no distinct-column assumption. -/
theorem multiplicity_total (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) : ∑ q,multiplicity E q=13 := by
  classical
  simp only [multiplicity,card_eq_sum_ones,sum_filter]
  rw [Finset.sum_comm]
  have hsingle (t : Fin 13) : (∑ q : Fin 16,if E.a t=vec 4 q.val then 1 else 0)=1 := by
    obtain ⟨r,hr,hv⟩ := exists_vec 4 (E.a t)
    let q : Fin 16 := ⟨r,hr⟩
    have he : E.a t=vec 4 q.val := hv.symm
    simp only [he,vec4_eq_iff]
    simp
  simp_rw [hsingle]
  simp

theorem multiplicity_zero (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (hn : ∀ t,E.a t≠0) :
    multiplicity E 0=0 := by
  classical
  unfold multiplicity
  change (univ.filter fun t => E.a t=vec 4 0).card=0
  have he : (univ.filter fun t => E.a t=vec 4 0)=(∅ : Finset (Fin 13)) := by
    ext t
    simp [vec_zero,hn t]
  rw [he,card_empty]

/-- Every point weight is the exact incidence sum of the same histogram. -/
theorem weight_multiplicities (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (u : Fin 16) :
    E.wt1 (vec 4 u.val)=∑ q : Fin 16,if vec 4 q.val ⬝ᵥ vec 4 u.val=1 then multiplicity E q else 0 := by
  classical
  unfold Decomp.wt1
  simp only [multiplicity,card_eq_sum_ones,sum_filter]
  have hdist (q : Fin 16) :
      (if vec 4 q.val ⬝ᵥ vec 4 u.val=1 then (∑ t : Fin 13,if E.a t=vec 4 q.val then 1 else 0) else 0)=
      ∑ t : Fin 13,if vec 4 q.val ⬝ᵥ vec 4 u.val=1 then (if E.a t=vec 4 q.val then 1 else 0) else 0 := by
    by_cases hz : vec 4 q.val ⬝ᵥ vec 4 u.val=1 <;> simp [hz]
  simp_rw [hdist]
  rw [Finset.sum_comm]
  apply sum_congr rfl
  intro t _
  obtain ⟨r,hr,hv⟩ := exists_vec 4 (E.a t)
  let q : Fin 16 := ⟨r,hr⟩
  have he : E.a t=vec 4 q.val := hv.symm
  rw [he]
  simp only [vec4_eq_iff]
  rw [Finset.sum_eq_single q]
  · simp
  · intro r _ hne
    simp [Ne.symm hne]
  · simp

end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.weight_multiplicities
