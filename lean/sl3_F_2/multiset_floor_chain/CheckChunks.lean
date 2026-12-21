import sl3_F_2.multiset_floor_chain.UFormat

namespace Sl3Rank.Sl3

theorem list_all_of_chunks {α : Type*} (l : List α) (f : α → Bool)
    (size blocks : ℕ) (hlen : l.length ≤ blocks*size)
    (h : ∀ i < blocks, ((l.drop (i*size)).take size).all f = true) : l.all f = true := by
  induction blocks generalizing l with
  | zero =>
    have hl : l = [] := List.eq_nil_of_length_eq_zero (by omega)
    simp [hl]
  | succ blocks ih =>
    have ht : (l.take size).all f = true := by simpa using h 0 (by omega)
    have hd : (l.drop size).all f = true := by
      apply ih
      · simp only [List.length_drop]
        rw [Nat.succ_mul] at hlen
        omega
      · intro i hi
        have he : size + i*size = (i+1)*size := by simp [Nat.add_mul,Nat.add_comm]
        simpa only [List.drop_drop,he] using h (i+1) (by omega)
    rw [← List.take_append_drop size l,List.all_append,ht,hd]
    rfl
end Sl3Rank.Sl3
