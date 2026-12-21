import sl3_F_2.radical_live_pairs19.Geometry

namespace Sl3Rank.Sl3.RadicalLivePairs
open Matrix Bits Sat PC Finset SharedCounters
set_option maxHeartbeats 1800000

/-- The lower ranks are inherited centralizer or pencil theorems. The new
finite geometry checks identify the actual radicals, not these rank bounds. -/
theorem Rec.rank_floor (p : Rec) (hp : p.ready=true) : p.d≤(tau.contract1 (vec 8 p.x)).rank := by
  have hg := p.geometry (p.geometry_ready hp)
  have ht := (p.ready_parts hp).2.2
  by_cases hk : p.kind<2
  · simpa [Rec.d,hk] using rank_contract_ge_four (vec 8 p.x)
      (vec_ne_zero (by norm_num;omega) (by omega))
  · have h0 : p.kind≠0 := by omega
    have h1 : p.kind≠1 := by omega
    have hf : (p.rows.length=2 ∧ p.x∉rank4) ∧ p.pencil.geometryOK=true := by
      simpa only [h0,h1,↓reduceIte,Bool.and_eq_true,decide_eq_true_eq] using ht
    simpa [Rec.d,hk] using rank_contract_ge_six p.x hg.2.1 (by omega) hf.1.2

theorem Rec.restriction_floor (p : Rec) (hp : p.ready=true) :
    p.rho≤tau.rrank (radical tau (vec 8 p.x)) ⊤ ⊤ := by
  have hg := p.geometry (p.geometry_ready hp)
  have ht := (p.ready_parts hp).2.2
  by_cases h0 : p.kind=0
  · have hf : p.rows.length=4 ∧ p.x∈flagsL := by
      simpa only [h0,↓reduceIte,decide_eq_true_eq] using ht
    simpa [Rec.rho,h0] using rrank_radical_flag_ge_13 p.x hf.2
  · by_cases h1 : p.kind=1
    · have hf : p.rows.length=4 ∧ p.x∈rank4 ∧ p.x∉flagsL := by
        simpa [h0,h1] using ht
      simpa [Rec.rho,h0,h1] using rrank_radical_ge_12 p.x hf.2.1
    · have hf : (p.rows.length=2 ∧ p.x∉rank4) ∧ p.pencil.geometryOK=true := by
        simpa only [h0,h1,↓reduceIte,Bool.and_eq_true,decide_eq_true_eq] using ht
      obtain ⟨a,b,he⟩ := List.length_eq_two.1 hf.1.1
      have hbound := p.pencil.plane_bound hf.2
      have hw : plane (vec 8 p.pencil.x) (vec 8 p.pencil.y)=radical tau (vec 8 p.x) := by
        rw [← hg.2.2.2,he,spanL_pair_eq_plane]
        simp [Rec.pencil,he]
      rw [hw] at hbound
      simpa only [Rec.pencil] using hbound

theorem Rec.room (p : Rec) (hp : p.ready=true) : 19<p.rho+2*p.d := by
  have hk := (p.ready_parts hp).2.1
  have hh : p.kind=0 ∨ p.kind=1 ∨ p.kind=2 ∨ p.kind=3 := by omega
  rcases hh with h | h | h | h <;> simp [Rec.rho,Rec.d,h]

theorem Rec.rows_nonempty_ready (p : Rec) (hp : p.ready=true) : p.rows≠[] := by
  have ht := (p.ready_parts hp).2.2
  by_cases h0 : p.kind=0
  · have hf : p.rows.length=4 ∧ p.x∈flagsL := by simpa [h0] using ht
    intro hz;rw [hz] at hf;simp at hf
  · by_cases h1 : p.kind=1
    · have hf : p.rows.length=4 ∧ p.x∈rank4 ∧ p.x∉flagsL := by simpa [h0,h1] using ht
      intro hz;rw [hz] at hf;simp at hf
    · have hf : (p.rows.length=2 ∧ p.x∉rank4) ∧ p.pencil.geometryOK=true := by
        simpa only [h0,h1,↓reduceIte,Bool.and_eq_true,decide_eq_true_eq] using ht
      intro hz;rw [hz] at hf;simp at hf

end Sl3Rank.Sl3.RadicalLivePairs
#print axioms Sl3Rank.Sl3.RadicalLivePairs.Rec.restriction_floor
