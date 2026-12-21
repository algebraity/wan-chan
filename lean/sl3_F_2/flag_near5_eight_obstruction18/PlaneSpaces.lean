import sl3_F_2.flag_near5_eight_obstruction18.PlaneTables

namespace Sl3Rank.AltThree.PlaneGeometry
open Matrix Finset Bits Superspaces
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

theorem rankRows_cons_eq_iff (n v : ℕ) (L : List ℕ) :
    rankRows n (v::L)=rankRows n L ↔ vec n v∈spanL n L := by
  have hle : spanL n L≤spanL n (v::L) := by rw [spanL_cons];exact le_sup_right
  constructor
  · intro h
    have heq : spanL n L=spanL n (v::L) := Submodule.eq_of_le_of_finrank_eq hle (by
      rw [← rankRows_eq,← rankRows_eq]
      exact h.symm)
    rw [heq]
    exact vec_mem_spanL (by simp)
  · intro h
    have hs : Submodule.span F2 ({vec n v} : Set (Fin n → F2))≤spanL n L :=
      (Submodule.span_singleton_le_iff_mem _ _).2 h
    rw [rankRows_eq,rankRows_eq,spanL_cons,sup_eq_right.2 hs]

def planeSpace (a : Fin 7) : Submodule F2 V3 := spanL 3 (planeCodes a)
def tensorSpace (a b : Fin 7) : Submodule F2 V9 := spanL 9 (tensorCodes a b)
def bigSpace (a b : Fin 7) : Submodule F2 V9 := spanL 9 (bigCodes a b)
def halfSpace (a : Fin 7) : Submodule F2 V9 := spanL 9 (halfCodes a)

theorem plane_mem (a : Fin 7) (v : V3) : v∈planeSpace a ↔ vec 3 (a.val+1) ⬝ᵥ v=0 := by
  obtain ⟨n,hn,he⟩ := Sl3.exists_vec 3 v
  rw [← he]
  exact (rankRows_cons_eq_iff 3 n (planeCodes a)).symm.trans (plane_member_checked a ⟨n,hn⟩)

theorem plane_dim (a : Fin 7) : Module.finrank F2 (planeSpace a)=2 := by
  rw [planeSpace,← rankRows_eq,plane_ranks]

theorem tensor_dim (a b : Fin 7) : Module.finrank F2 (tensorSpace a b)=4 := by
  rw [tensorSpace,← rankRows_eq,tensor_ranks]

theorem big_sup (a b : Fin 7) : bigSpace a b=altSpace⊔tensorSpace a b := spanL_append _ _ _

theorem big_dim (a b : Fin 7) : Module.finrank F2 (bigSpace a b)=(if a=b then 6 else 7) := by
  rw [bigSpace,← rankRows_eq,big_ranks]

theorem half_dim (a : Fin 7) : Module.finrank F2 (halfSpace a)=6 ∧
    Module.finrank F2 (spanL 9 (altCodes++halfCodes a))=8 := by
  constructor
  · rw [halfSpace,← rankRows_eq];exact (half_ranks a).1
  · rw [← rankRows_eq];exact (half_ranks a).2

/-- A nonzero binary rank-one matrix in Alt3 plus P tensor P has both
ordered factors in P. Zero products are explicitly allowed separately. -/
theorem same_plane_product (a : Fin 7) (u v : V3) (h : productVector u v∈bigSpace a a) :
    u=0 ∨ v=0 ∨ (u∈planeSpace a ∧ v∈planeSpace a) := by
  obtain ⟨i,hi,hei⟩ := Sl3.exists_vec 3 u
  obtain ⟨j,hj,hej⟩ := Sl3.exists_vec 3 v
  rw [← hei,← hej,← product_code_checked ⟨i,hi⟩ ⟨j,hj⟩] at h
  have hr : rankRows 9 (productCode i j::bigCodes a a)=rankRows 9 (bigCodes a a) :=
    (rankRows_cons_eq_iff _ _ _).2 h
  rcases same_plane_rankone_checked a ⟨i,hi⟩ ⟨j,hj⟩ hr with hz | hz | hh
  · change i=0 at hz
    left;rw [← hei,hz,vec_zero]
  · change j=0 at hz
    right;left;rw [← hej,hz,vec_zero]
  · exact Or.inr (Or.inr ⟨(plane_mem a u).2 (hei ▸ hh.1),(plane_mem a v).2 (hej ▸ hh.2)⟩)

end Sl3Rank.AltThree.PlaneGeometry
#print axioms Sl3Rank.AltThree.PlaneGeometry.same_plane_product
#print axioms Sl3Rank.AltThree.PlaneGeometry.half_dim
