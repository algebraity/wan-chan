import sl3_F_2.code19_tight_domain_obstruction18.Tight

namespace Sl3Rank.CodeTightDomains
open Matrix Finset
set_option maxHeartbeats 1400000

/-- The ordered bases of a binary plane are its six nonzero unequal pairs. -/
theorem binary_plane_pair {ι : Type*} (p v b c : ι → F2)
    (hp : p≠0) (hv : v≠0) (hpv : p≠v)
    (hb : b=0 ∨ b=p ∨ b=v ∨ b=p+v)
    (hc : c=0 ∨ c=p ∨ c=v ∨ c=p+v)
    (hb0 : b≠0) (hc0 : c≠0) (hbc : b≠c) :
    (b=p ∧ c=v) ∨ (b=p ∧ c=p+v) ∨
    (b=v ∧ c=p) ∨ (b=p+v ∧ c=p) ∨
    (b=v ∧ c=p+v) ∨ (b=p+v ∧ c=v) := by
  rcases hb with rfl | rfl | rfl | rfl <;>
    rcases hc with rfl | rfl | rfl | rfl <;> simp_all

noncomputable def pairDelta {ι : Type*} (p b c : ι → F2) : F2 := by
  classical
  exact if b=p ∨ c=p then 0 else 1

theorem plane_pair_diagonal {ι : Type*} [Fintype ι] (p v b c z : ι → F2)
    (hp : p≠0) (hv : v≠0) (hpv : p≠v)
    (hb : b=0 ∨ b=p ∨ b=v ∨ b=p+v)
    (hc : c=0 ∨ c=p ∨ c=v ∨ c=p+v)
    (hb0 : b≠0) (hc0 : c≠0) (hbc : b≠c) (hz : p ⬝ᵥ z=0) :
    (b ⬝ᵥ z)*(c ⬝ᵥ z)=pairDelta p b c*(v ⬝ᵥ z) := by
  classical
  rcases binary_plane_pair p v b c hp hv hpv hb hc hb0 hc0 hbc with
    ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;>
    simp [pairDelta,hz,add_dotProduct,hpv,hpv.symm,hv,F2.mul_self]

theorem plane_pair_switch {ι : Type*} (p v b c : ι → F2)
    (hp : p≠0) (hv : v≠0) (hpv : p≠v)
    (hb : b=0 ∨ b=p ∨ b=v ∨ b=p+v)
    (hc : c=0 ∨ c=p ∨ c=v ∨ c=p+v)
    (hb0 : b≠0) (hc0 : c≠0) (hbc : b≠c) (hd : pairDelta p b c=1) :
    ∃ e : F2,b=v+e • p ∧ c=v+(e+1) • p := by
  classical
  rcases binary_plane_pair p v b c hp hv hpv hb hc hb0 hc0 hbc with
    ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · simp [pairDelta] at hd
  · simp [pairDelta] at hd
  · simp [pairDelta] at hd
  · simp [pairDelta] at hd
  · refine ⟨0,?_⟩;simp [add_comm]
  · refine ⟨1,?_⟩;simp [show (1 : F2)+1=0 from rfl,add_comm]

theorem switch_product (p1 p2 v1 v2 e : F2) :
    (v1+e*p1)*(v2+(e+1)*p2)=v1*(v2+p2)+e*(p1*v2+v1*p2) := by
  revert p1 p2 v1 v2 e;decide +kernel

/-- A common opposite covector in each term bounds every first contraction
by two, including zero or repeated first factors. -/
theorem common_pair_contraction_rank_le_two {ι : Type*} [Fintype ι]
    {r : ℕ} (D : Decomp ι ι ι r) (p x : ι → F2)
    (h : ∀ t,D.b t=p ∨ D.c t=p) : (D.eval.contract1 x).rank≤2 := by
  classical
  let u : ι → F2 := ∑ t,if D.b t=p then (D.a t ⬝ᵥ x) • D.c t else 0
  let w : ι → F2 := ∑ t,if D.b t=p then 0 else (D.a t ⬝ᵥ x) • D.b t
  have he : D.eval.contract1 x=vecMulVec p u+vecMulVec w p := by
    rw [D.contract1_eval]
    ext i j
    simp only [Matrix.sum_apply,Matrix.smul_apply,Matrix.add_apply,Pi.add_apply,Matrix.vecMulVec_apply,
      smul_eq_mul,u,w,Finset.sum_apply,Pi.smul_apply,Pi.zero_apply]
    rw [Finset.mul_sum,Finset.sum_mul,← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro t ht
    by_cases hb : D.b t=p
    · simp [hb,mul_assoc,mul_comm,mul_left_comm]
    · have hc := (h t).resolve_left hb
      simp [hb,hc,mul_assoc]
  rw [he]
  have hh := rank_add_le (vecMulVec p u) (vecMulVec w p)
  have h1 := Matrix.rank_vecMulVec_le p u
  have h2 := Matrix.rank_vecMulVec_le w p
  omega

end Sl3Rank.CodeTightDomains
#print axioms Sl3Rank.CodeTightDomains.common_pair_contraction_rank_le_two
