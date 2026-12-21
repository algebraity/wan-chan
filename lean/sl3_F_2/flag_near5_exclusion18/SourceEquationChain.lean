import sl3_F_2.flag_near5_exclusion18.SourceMinorStep
namespace Sl3Rank.BinaryMinor
open Matrix Finset Bits CodeTightDomains
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

def SourceHolds {n : ℕ} (v : Fin n → F2) (rows rhs : List ℕ) : Prop :=
  ∀ j,j<rows.length → rowEquation v (rows.getD j 0) (rhs.getD j 0)

theorem getD_append_left_nat (rows tail : List ℕ) (j : ℕ) (h : j<rows.length) :
    (rows++tail).getD j 0=rows.getD j 0 := by
  simp only [List.getD_eq_getElem?_getD,List.getElem?_append_left h]

theorem getD_append_last_nat (rows : List ℕ) (r : ℕ) :
    (rows++[r]).getD rows.length 0=r := by
  simp only [List.getD_eq_getElem?_getD,List.getElem?_append_right le_rfl,Nat.sub_self]
  rfl

theorem sourceHolds_append {n : ℕ} (v : Fin n → F2) (rows rhs : List ℕ)
    (hlen : rows.length=rhs.length) (h : SourceHolds v rows rhs)
    (r b : ℕ) (hr : rowEquation v r b) : SourceHolds v (rows++[r]) (rhs++[b]) := by
  intro j hj
  by_cases hlt : j<rows.length
  · rw [getD_append_left_nat rows [r] j hlt,
      getD_append_left_nat rhs [b] j (hlen ▸ hlt)]
    exact h j hlt
  · have he : j=rows.length := by simp only [List.length_append,List.length_singleton] at hj;omega
    subst j
    rw [getD_append_last_nat]
    have hh : (rhs++[b]).getD rows.length 0=b := by rw [hlen,getD_append_last_nat]
    rwa [hh]

def sourcePrefix {n : ℕ} (rows : List ℕ) (steps : ℕ → SourceMinorStep n) : ℕ → List ℕ
  | 0 => rows
  | i+1 => sourcePrefix rows steps i++[(steps i).targetRow]

def rhsPrefix {n : ℕ} (rhs : List ℕ) (steps : ℕ → SourceMinorStep n) : ℕ → List ℕ
  | 0 => rhs
  | i+1 => rhsPrefix rhs steps i++[(steps i).targetRhs]

theorem prefix_lengths {n : ℕ} (rows rhs : List ℕ) (steps : ℕ → SourceMinorStep n)
    (hlen : rows.length=rhs.length) (i : ℕ) :
    (sourcePrefix rows steps i).length=(rhsPrefix rhs steps i).length := by
  induction i with
  | zero => exact hlen
  | succ i ih => simp only [sourcePrefix,rhsPrefix,List.length_append,List.length_singleton,ih]

/-- A finite series of checked minor consequences extends the source system
only by equations forced by the same actual original-variable vector. -/
theorem source_chain_sound {n : ℕ} (rows rhs : List ℕ) (steps : ℕ → SourceMinorStep n)
    (hlen : rows.length=rhs.length) (N : ℕ) (v : Fin n → F2)
    (hsource : SourceHolds v rows rhs)
    (hg : ∀ i,i<N → (steps i).good (sourcePrefix rows steps i) (rhsPrefix rhs steps i))
    (hm : ∀ i,i<N → ∀ m : Fin (steps i).count,
      (vec n ((steps i).readouts m 0).mask ⬝ᵥ v)*(vec n ((steps i).readouts m 3).mask ⬝ᵥ v)+
      (vec n ((steps i).readouts m 1).mask ⬝ᵥ v)*(vec n ((steps i).readouts m 2).mask ⬝ᵥ v)=0) :
    SourceHolds v (sourcePrefix rows steps N) (rhsPrefix rhs steps N) := by
  have H : ∀ i,i≤N → SourceHolds v (sourcePrefix rows steps i) (rhsPrefix rhs steps i) := by
    intro i
    induction i with
    | zero => intro _;exact hsource
    | succ i ih =>
      intro hi
      have hp := ih (by omega)
      exact sourceHolds_append v _ _ (prefix_lengths rows rhs steps hlen i) hp _ _
        ((steps i).sound _ _ (hg i (by omega)) v hp (hm i (by omega)))
  exact H N le_rfl
end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.source_chain_sound
