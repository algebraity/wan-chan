import P_6_3.compact_support_averaging_lower_bound.Support

open scoped BigOperators
namespace TanukiP63.Support
noncomputable section
set_option maxHeartbeats 0

/-- An actual field linear combination of the explicit input list. -/
def combine {d : Nat} (e : Fin d → VecIn) (c : Fin d → F3) : VecIn :=
  fun i => ∑ j : Fin d,c j*e j i

def family {d m n : Nat} (e : Fin d → VecIn) (c : Fin n → Fin m → Fin d → F3) :
    Fin n → Fin m → VecIn := fun h a => combine e (c h a)

def Activity {d m n : Nat} (c : Fin n → Fin m → Fin d → F3) (h : Fin d → F3) (k : Fin n) : Prop :=
  ∃ a : Fin m,(∑ j : Fin d,c k a j*h j)≠0

instance activeDecidable {r d : Nat} (u : Fin r → VecIn) (e : Fin d → VecIn) (s : Fin r) : Decidable (Active u e s) := by
  unfold Active
  infer_instance

instance activityDecidable {d m n : Nat} (c : Fin n → Fin m → Fin d → F3) (h : Fin d → F3) (k : Fin n) : Decidable (Activity c h k) := by
  unfold Activity
  infer_instance

def activityCount {d m n : Nat} (c : Fin n → Fin m → Fin d → F3) (h : Fin d → F3) : Nat := by
  classical
  exact ∑ k : Fin n,if Activity c h k then 1 else 0

theorem count_eq_sum {r d : Nat} (u : Fin r → VecIn) (e : Fin d → VecIn) :
    count u e=∑ s : Fin r,if Active u e s then 1 else 0 := by
  classical
  simp only [count,activeSet,Finset.card_eq_sum_ones,Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro s _
  by_cases hs : Active u e s
  · simp only [ite_eq_left hs]
  · simp only [ite_eq_right hs]

theorem eval_combine {d : Nat} (u : VecIn) (e : Fin d → VecIn) (c : Fin d → F3) :
    linearEval u (combine e c)=∑ j : Fin d,c j*linearEval u (e j) := by
  unfold linearEval combine
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  apply Finset.sum_congr rfl
  intro i _
  ring

theorem active_family {r d m n : Nat} (u : Fin r → VecIn) (e : Fin d → VecIn)
    (c : Fin n → Fin m → Fin d → F3) (s : Fin r) (k : Fin n) :
    Active u (family e c k) s ↔ Activity c (fun j => linearEval (u s) (e j)) k := by
  simp only [Active,family,Activity,eval_combine]

/-- Every explicit coordinate functional satisfies the finite activity cap.
This is the exact interface for the13-plane/12 and40-three-space/39 data,
including the zero restricted functional. -/
def ActivityCap {d m n : Nat} (c : Fin n → Fin m → Fin d → F3) (t : Nat) : Prop :=
  ∀ h : Fin d → F3,activityCount c h≤t*(if ∃ j : Fin d,h j≠0 then 1 else 0)

theorem averaging {r d m n : Nat} (u : Fin r → VecIn) (e : Fin d → VecIn)
    (c : Fin n → Fin m → Fin d → F3) (t : Nat) (hc : ActivityCap c t) :
    (∑ k : Fin n,count u (family e c k))≤t*count u e := by
  classical
  simp_rw [count_eq_sum]
  rw [Finset.sum_comm,Finset.mul_sum]
  apply Finset.sum_le_sum
  intro s _
  simpa only [Active,family,eval_combine,Activity,activityCount] using hc (fun j => linearEval (u s) (e j))

theorem averaged_lower {r d m n : Nat} (u : Fin r → VecIn) (e : Fin d → VecIn)
    (c : Fin n → Fin m → Fin d → F3) (t lower : Nat) (hc : ActivityCap c t)
    (bounds : Fin n → Nat) (hb : ∀ k,bounds k≤count u (family e c k))
    (hs : t*(lower-1)<∑ k : Fin n,bounds k) : lower≤count u e := by
  have hsum : (∑ k : Fin n,bounds k)≤t*count u e :=
    (Finset.sum_le_sum (fun k _ => hb k)).trans (averaging u e c t hc)
  by_contra hn
  have hh : count u e≤lower-1 := by omega
  exact (Nat.not_lt.mpr (hsum.trans (Nat.mul_le_mul_left t hh))) hs

/-- Explicit linear combinations give support monotonicity; no unproved
RREF/span catalog premise is needed when replacing list bases. -/
theorem combination_support_le {r d m : Nat} (u : Fin r → VecIn) (e : Fin d → VecIn)
    (c : Fin m → Fin d → F3) : count u (fun a => combine e (c a))≤count u e := by
  classical
  apply Finset.card_le_card
  intro s hs
  have ha : Active u (fun a => combine e (c a)) s := by simpa [activeSet] using hs
  have hbase : Active u e s := by
    by_contra hz
    obtain ⟨a,ha⟩ := ha
    apply ha
    rw [eval_combine]
    apply Finset.sum_eq_zero
    intro j _
    have hj : linearEval (u s) (e j)=0 := by
      by_contra hn
      exact hz ⟨j,hn⟩
    rw [hj,mul_zero]
  simpa [activeSet] using hbase

/-- Inactive positions can be counted directly on the finite input list. -/
theorem support_plus_inactive_le {r d : Nat} (u : Fin r → VecIn) (e : Fin d → VecIn)
    (inactive : Finset (Fin r)) (hi : ∀ s∈inactive,¬Active u e s) :
    count u e+inactive.card≤r := by
  classical
  have hd : Disjoint (activeSet u e) inactive := by
    apply Finset.disjoint_left.mpr
    intro s hs ht
    exact hi s ht (by simpa [activeSet] using hs)
  have hh := Finset.card_le_card (Finset.subset_univ ((activeSet u e)∪inactive))
  rw [Finset.card_union_of_disjoint hd,Finset.card_univ,Fintype.card_fin] at hh
  exact hh

#print axioms averaging
#print axioms averaged_lower
#print axioms combination_support_le
#print axioms support_plus_inactive_le
end
end TanukiP63.Support
