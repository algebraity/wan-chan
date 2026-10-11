import P_6_3.activity_cap_transfer.ActivityTransfer

open scoped BigOperators
namespace TanukiP63.Support
noncomputable section
set_option maxHeartbeats 0

/-- A proved permutation changes only the order of finite member indicators. -/
theorem activity_count_reindex {d m n : Nat}
    (k : Fin n → Fin m → Fin d → F3) (perm : Equiv.Perm (Fin n))
    (h : Fin d → F3) :
    activityCount (fun t => k (perm t)) h = activityCount k h := by
  classical
  unfold activityCount
  change (∑ t : Fin n,if Activity k h (perm t) then 1 else 0) =
    ∑ t : Fin n,if Activity k h t then 1 else 0
  exact Equiv.sum_comp perm (fun t : Fin n => if Activity k h t then (1 : Nat) else 0)

theorem activity_cap_reindex {d m n : Nat}
    (k : Fin n → Fin m → Fin d → F3) (perm : Equiv.Perm (Fin n))
    (bound : Nat) (hk : ActivityCap k bound) :
    ActivityCap (fun t => k (perm t)) bound := by
  intro h
  rw [activity_count_reindex]
  exact hk h

/-- Actual row inclusion against a permuted containing family transfers its
cap. The permutation is an equivalence, rather than an unproved index table. -/
theorem activity_cap_of_permuted_row_inclusion {d m p n : Nat}
    (c : Fin n → Fin m → Fin d → F3)
    (k : Fin n → Fin p → Fin d → F3)
    (w : Fin n → Fin m → Fin p → F3)
    (perm : Equiv.Perm (Fin n))
    (hc : ∀ t a j,c t a j=∑ b : Fin p,w t a b*k (perm t) b j)
    (bound : Nat) (hk : ActivityCap k bound) : ActivityCap c bound :=
  activity_cap_of_row_inclusion c (fun t => k (perm t)) w hc bound
    (activity_cap_reindex k perm bound hk)

#print axioms activity_count_reindex
#print axioms activity_cap_reindex
#print axioms activity_cap_of_permuted_row_inclusion
end
end TanukiP63.Support
