import P_6_3.compact_support_averaging_lower_bound.Averaging

open scoped BigOperators
namespace TanukiP63.Support
noncomputable section
set_option maxHeartbeats 0

/-- Actual field row inclusion, with the family-member indices fixed. -/
theorem row_eval_of_row_inclusion {d m p n : Nat}
    (c : Fin n → Fin m → Fin d → F3)
    (k : Fin n → Fin p → Fin d → F3)
    (w : Fin n → Fin m → Fin p → F3)
    (hc : ∀ t a j, c t a j = ∑ b : Fin p, w t a b * k t b j)
    (h : Fin d → F3) (t : Fin n) (a : Fin m) :
    (∑ j : Fin d, c t a j * h j) =
      ∑ b : Fin p, w t a b * (∑ j : Fin d, k t b j * h j) := by
  simp_rw [hc, Finset.sum_mul]
  rw [Finset.sum_comm]
  simp_rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro b _
  apply Finset.sum_congr rfl
  intro j _
  ring

/-- A nonzero evaluation on an included row forces a nonzero evaluation on
one row of the containing member. No row-basis inverse is required. -/
theorem activity_of_row_inclusion {d m p n : Nat}
    (c : Fin n → Fin m → Fin d → F3)
    (k : Fin n → Fin p → Fin d → F3)
    (w : Fin n → Fin m → Fin p → F3)
    (hc : ∀ t a j, c t a j = ∑ b : Fin p, w t a b * k t b j)
    (h : Fin d → F3) (t : Fin n) :
    Activity c h t → Activity k h t := by
  rintro ⟨a, ha⟩
  by_contra hn
  have hz : ∀ b : Fin p, (∑ j : Fin d, k t b j * h j) = 0 := by
    intro b
    by_contra hb
    exact hn ⟨b, hb⟩
  apply ha
  rw [row_eval_of_row_inclusion c k w hc h t a]
  simp only [hz, mul_zero, Finset.sum_const_zero]

theorem activity_count_le_of_row_inclusion {d m p n : Nat}
    (c : Fin n → Fin m → Fin d → F3)
    (k : Fin n → Fin p → Fin d → F3)
    (w : Fin n → Fin m → Fin p → F3)
    (hc : ∀ t a j, c t a j = ∑ b : Fin p, w t a b * k t b j)
    (h : Fin d → F3) : activityCount c h ≤ activityCount k h := by
  classical
  unfold activityCount
  apply Finset.sum_le_sum
  intro t _
  by_cases ht : Activity c h t
  · have hk := activity_of_row_inclusion c k w hc h t ht
    simp only [ite_eq_left ht, ite_eq_left hk, le_refl]
  · simp only [ite_eq_right ht]
    exact Nat.zero_le _

/-- One standard coordinate-kernel cap transfers to any explicitly included
family having the same member indices. -/
theorem activity_cap_of_row_inclusion {d m p n : Nat}
    (c : Fin n → Fin m → Fin d → F3)
    (k : Fin n → Fin p → Fin d → F3)
    (w : Fin n → Fin m → Fin p → F3)
    (hc : ∀ t a j, c t a j = ∑ b : Fin p, w t a b * k t b j)
    (bound : Nat) (hk : ActivityCap k bound) : ActivityCap c bound := by
  intro h
  exact (activity_count_le_of_row_inclusion c k w hc h).trans (hk h)

#print axioms row_eval_of_row_inclusion
#print axioms activity_of_row_inclusion
#print axioms activity_count_le_of_row_inclusion
#print axioms activity_cap_of_row_inclusion
end
end TanukiP63.Support
