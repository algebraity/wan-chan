import sl3_F_2.flag_near5_exclusion18.LiveCapacity
namespace Sl3Rank.BinaryMinor
open Matrix Finset Bits
set_option maxHeartbeats 4000000

def boolSlotCount (f : Fin 13 → Bool) : ℕ := (univ.filter fun t => f t=true).card

/-- Domain statistics are checked once per distinct basis list, then their
Boolean slot counts can be reused across all complete branch tables. -/
theorem point_capacity_eq_cached {n : ℕ} (D : Fin n → List ℕ)
 (ix : Fin 13 → Fin n) (q : Fin 7 → F2) (stats : Fin n → Bool)
 (hs : ∀ d,(D d).any (fun b => decide (vec 7 b ⬝ᵥ q=1))=stats d) :
 basisCapacity7 (fun t => D (ix t)) q=boolSlotCount (fun t => stats (ix t)) := by
 unfold basisCapacity7 boolSlotCount
 congr 1
 ext t
 simp only [mem_filter,mem_univ,true_and,hs]

theorem live_capacity_eq_cached {n m : ℕ} (D : Fin n → List ℕ)
 (ix : Fin 13 → Fin n) (P : Matrix (Fin m) (Fin 7) F2) (stats : Fin n → Bool)
 (hs : ∀ d,(D d).any (fun b => decide (P*ᵥ vec 7 b≠0))=stats d) :
 basisLiveCapacity7 (fun t => D (ix t)) P=boolSlotCount (fun t => stats (ix t)) := by
 unfold basisLiveCapacity7 boolSlotCount
 congr 1
 ext t
 simp only [mem_filter,mem_univ,true_and,hs]

def activeMatrixLive {m : ℕ} (g : Fin 13 → Fin 7 → F2)
 (P : Matrix (Fin m) (Fin 7) F2) (X : Fin 13 → Bool) : ℕ :=
 (univ.filter fun t => X t=true ∧ P*ᵥ g t≠0).card

def basisActiveLiveCapacity {m : ℕ} (B : Fin 13 → List ℕ)
 (P : Matrix (Fin m) (Fin 7) F2) (X : Fin 13 → Bool) : ℕ :=
 (univ.filter fun t => X t=true ∧ (B t).any (fun b => decide (P*ᵥ vec 7 b≠0))=true).card

theorem activeMatrixLive_le_basis_capacity {m : ℕ} (g : Fin 13 → Fin 7 → F2)
 (B : Fin 13 → List ℕ) (hmem : ∀ t,g t∈spanL 7 (B t))
 (P : Matrix (Fin m) (Fin 7) F2) (X : Fin 13 → Bool) :
 activeMatrixLive g P X≤basisActiveLiveCapacity B P X := by
 classical
 apply card_le_card
 intro t ht
 have H := (mem_filter.1 ht).2
 refine mem_filter.2 ⟨mem_univ _,H.1,?_⟩
 by_cases h : ∃ b∈B t,P*ᵥ vec 7 b≠0
 · obtain ⟨b,hb,hv⟩ := h
   exact List.any_eq_true.2 ⟨b,hb,by simpa only [decide_eq_true_eq] using hv⟩
 · have hz (b : ℕ) (hb : b∈B t) : P*ᵥ vec 7 b=0 := by
     by_contra hh
     exact h ⟨b,hb,hh⟩
   exact False.elim (H.2 (mulVec_zero_of_mem_spanL P (B t) (g t) hz (hmem t)))

theorem active_capacity_eq_cached {n m : ℕ} (D : Fin n → List ℕ)
 (ix : Fin 13 → Fin n) (P : Matrix (Fin m) (Fin 7) F2) (stats : Fin n → Bool)
 (X : Fin 13 → Bool) (hs : ∀ d,(D d).any (fun b => decide (P*ᵥ vec 7 b≠0))=stats d) :
 basisActiveLiveCapacity (fun t => D (ix t)) P X=
   boolSlotCount (fun t => X t && stats (ix t)) := by
 unfold basisActiveLiveCapacity boolSlotCount
 congr 1
 ext t
 simp only [mem_filter,mem_univ,true_and,hs,Bool.and_eq_true]
end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.point_capacity_eq_cached
#print axioms Sl3Rank.BinaryMinor.live_capacity_eq_cached
#print axioms Sl3Rank.BinaryMinor.activeMatrixLive_le_basis_capacity
#print axioms Sl3Rank.BinaryMinor.active_capacity_eq_cached
