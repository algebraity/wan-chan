import sl3_F_2.affine_cap12_query.Data

namespace Sl3Rank.Sat.AffineCap12
open Bits Matrix Finset
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

theorem point_nonzero : ∀ x : Fin 32,1≤x.val → vec 5 x.val≠0 := by decide +kernel

theorem point32_injective : ∀ i j : Fin 32,vec 5 i.val=vec 5 j.val → i=j := by decide +kernel

theorem point_injective : ∀ i j : Fin 31,vec 5 (i.val+1)=vec 5 (j.val+1) → i=j := by decide +kernel

theorem point_cover : ∀ x : Fin 5 → F2,x≠0 → ∃ j : Fin 31,vec 5 (j.val+1)=x := by decide +kernel

def envS (S : Finset (Fin 5 → F2)) (n : ℕ) : Bool := decide (vec 5 (n+1)∈S)

theorem membership_count (S : Finset (Fin 5 → F2)) (hzero : 0∉S) :
    cntT ((List.range 31).map (envS S))=S.card := by
  rw [cntT_map_range]
  apply card_bij (fun j _ => vec 5 (j.val+1))
  · intro j hj
    simpa only [envS,decide_eq_true_eq] using (mem_filter.1 hj).2
  · intro i hi j hj he
    exact point_injective i j he
  · intro x hx
    have hx0 : x≠0 := by intro he;rw [he] at hx;exact hzero hx
    obtain ⟨j,hj⟩ := point_cover x hx0
    refine ⟨j,?_,hj⟩
    apply mem_filter.2
    refine ⟨mem_univ _,?_⟩
    simp only [envS,decide_eq_true_eq]
    rwa [hj]

end Sl3Rank.Sat.AffineCap12
#print axioms Sl3Rank.Sat.AffineCap12.membership_count
