import sl3_F_2.flag_near5_tight_four_obstruction18.Support

namespace Sl3Rank.Sl3.FlagFour
open Matrix Finset Bits PC
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

abbrev V8 := Fin 8 → F2

def radicalCodes : List ℕ := [1,2,32,64]
def quotientRows : Matrix (Fin 3) (Fin 8) F2 := ![vec 8 2,vec 8 32,vec 8 64]
def sliceRows : Matrix (Fin 3) (Fin 8) F2 := ![vec 8 4,vec 8 16,vec 8 8]

def dot8 (v : V8) : V8 →ₗ[F2] F2 where
  toFun w := v ⬝ᵥ w
  map_add' w z := dotProduct_add v w z
  map_smul' c w := dotProduct_smul c v w

theorem radical_generators_checked : ∀ m∈radicalCodes,
    tau.contract1 (vec 8 1) *ᵥ vec 8 m=0 := by decide +kernel

theorem radical_cover_checked : ∀ m : Fin 256,
    tau.contract1 (vec 8 1) *ᵥ vec 8 m.val=0 →
      reduce (echelon 8 radicalCodes) m.val=0 := by decide +kernel

theorem canonical_radical : radical tau (vec 8 1)=spanL 8 radicalCodes := by
  apply le_antisymm
  · intro v hv
    obtain ⟨m,hm,rfl⟩ := Sl3.exists_vec 8 v
    exact AltThree.ProjectionTwo.reduce_zero_mem radicalCodes (radical_cover_checked ⟨m,hm⟩ (mem_radical.1 hv))
  · apply spanL_le_iff.2
    intro m hm
    exact mem_radical.2 (radical_generators_checked m hm)

theorem slice_tensor_checked : tau.map sliceRows quotientRows quotientRows=AltThree.tensor := by
  decide +kernel

theorem radical_cube_checked : tau.map quotientRows quotientRows quotientRows=0 := by
  decide +kernel

/-- An x-inactive covector is determined on W by its three quotient values. -/
theorem vanish_radical_of_quotient_zero (v : V8) (hx : v ⬝ᵥ vec 8 1=0)
    (hv : quotientRows *ᵥ v=0) : ∀ w∈radical tau (vec 8 1),v ⬝ᵥ w=0 := by
  have h0 : v ⬝ᵥ vec 8 2=0 := by
    have hh := congrFun hv 0
    change vec 8 2 ⬝ᵥ v=0 at hh
    rwa [dotProduct_comm] at hh
  have h1 : v ⬝ᵥ vec 8 32=0 := by
    have hh := congrFun hv 1
    change vec 8 32 ⬝ᵥ v=0 at hh
    rwa [dotProduct_comm] at hh
  have h2 : v ⬝ᵥ vec 8 64=0 := by
    have hh := congrFun hv 2
    change vec 8 64 ⬝ᵥ v=0 at hh
    rwa [dotProduct_comm] at hh
  have hs : spanL 8 radicalCodes≤LinearMap.ker (dot8 v) := by
    apply spanL_le_iff.2
    intro m hm
    simp only [radicalCodes,List.mem_cons,List.not_mem_nil,or_false] at hm
    rcases hm with rfl | rfl | rfl | rfl
    · exact hx
    · exact h0
    · exact h1
    · exact h2
  rw [← canonical_radical] at hs
  exact hs

/-- All nine remaining restrictions are nonzero in the actual quotient U. -/
theorem remaining_quotient_nonzero (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=4) (hc : D.wt3 (vec 8 1)=5)
    (t : Fin 18) (ht : t∈remainingSlots D (vec 8 1)) :
    quotientRows *ᵥ D.a t≠0 ∧ quotientRows *ᵥ D.b t≠0 ∧ quotientRows *ᵥ D.c t≠0 := by
  have hx : 1∈flagsL := by decide +kernel
  have hf := remaining_facts D hD 1 hx ha hb hc t ht
  exact ⟨fun hh => hf.2.2.2.1 (vanish_radical_of_quotient_zero _ hf.1 hh),
    fun hh => hf.2.2.2.2.1 (vanish_radical_of_quotient_zero _ hf.2.1 hh),
    fun hh => hf.2.2.2.2.2 (vanish_radical_of_quotient_zero _ hf.2.2.1 hh)⟩

end Sl3Rank.Sl3.FlagFour
#print axioms Sl3Rank.Sl3.FlagFour.canonical_radical
#print axioms Sl3Rank.Sl3.FlagFour.remaining_quotient_nonzero
