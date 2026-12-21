import sl3_F_2.affine_cap12_query.Model
import sl3_F_2.affine_cap12_query.Points

namespace Sl3Rank.Sat.AffineCap12
open Bits Matrix Finset
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

def SumFree (S : Finset (Fin 5 → F2)) : Prop :=
  ∀ x∈S,∀ y∈S,x≠y → x+y∉S

def NoAffine (S : Finset (Fin 5 → F2)) : Prop :=
  ∀ a : Fin 5 → F2,a≠0 → ∃ x,x∈S ∧ a ⬝ᵥ x=0

theorem cap_model (S : Finset (Fin 5 → F2)) (hzero : 0∉S) (hcount : 12≤S.card)
    (hfree : SumFree S) (hnon : NoAffine S) :
    ∃ σ : ℕ → Bool,(toCNF encode).eval σ=true := by
  apply encode_sat (envS S)
  · rwa [membership_count S hzero]
  · intro g hg
    obtain ⟨h1,h12,h23,h31,hxor⟩ := triples_ready g hg
    have hne : vec 5 g.1≠vec 5 g.2.1 := by
      intro he
      have hh := point32_injective ⟨g.1,by omega⟩ ⟨g.2.1,by omega⟩ he
      have hh' := congrArg Fin.val hh
      simp only [Fin.val_mk] at hh'
      omega
    by_cases hx : vec 5 g.1∈S
    · by_cases hy : vec 5 g.2.1∈S
      · have hz : vec 5 g.2.2∉S := by
          rw [hxor,vec_xor]
          exact hfree _ hx _ hy hne
        simp [envS,Nat.sub_add_cancel h1,Nat.sub_add_cancel (show 1≤g.2.1 by omega),
          Nat.sub_add_cancel (show 1≤g.2.2 by omega),hx,hy,hz]
      · simp [envS,Nat.sub_add_cancel (show 1≤g.2.1 by omega),hy]
    · simp [envS,Nat.sub_add_cancel h1,hx]
  · intro g hg
    obtain ⟨h1,h31,hbounds,hgeom⟩ := kernels_ready g hg
    obtain ⟨x,hx,hax⟩ := hnon (vec 5 g.1) (point_nonzero ⟨g.1,by omega⟩ h1)
    have hx0 : x≠0 := by intro he;rw [he] at hx;exact hzero hx
    obtain ⟨j,hj⟩ := point_cover x hx0
    have hjmem : j.val+1∈g.2 := (hgeom ⟨j.val+1,by omega⟩ (by simp only [Fin.val_mk];omega)).2 (by rwa [hj])
    rw [List.any_map,List.any_eq_true]
    refine ⟨j.val+1,hjmem,?_⟩
    simpa only [Function.comp_apply,envS,Nat.add_sub_cancel,hj,id_eq,decide_eq_true_eq] using hx

/-- The frozen finite refutation supplies exactly the missing affine-cap lemma. -/
theorem affine_of_unsat (hu : (toCNF encode).Unsat)
    (S : Finset (Fin 5 → F2)) (hzero : 0∉S) (hcount : 12≤S.card) (hfree : SumFree S) :
    ∃ a : Fin 5 → F2,a≠0 ∧ ∀ x∈S,a ⬝ᵥ x=1 := by
  classical
  by_contra hn
  have hnon : NoAffine S := by
    intro a ha
    have hh : ¬∀ x∈S,a ⬝ᵥ x=1 := by intro h;exact hn ⟨a,ha,h⟩
    push Not at hh
    obtain ⟨x,hx,hneq⟩ := hh
    exact ⟨x,hx,(by decide +kernel : ∀ b : F2,b≠1 → b=0) _ hneq⟩
  obtain ⟨σ,hσ⟩ := cap_model S hzero hcount hfree hnon
  have hh := hu σ
  rw [hσ] at hh
  exact Bool.noConfusion hh

end Sl3Rank.Sat.AffineCap12
#print axioms Sl3Rank.Sat.AffineCap12.affine_of_unsat
