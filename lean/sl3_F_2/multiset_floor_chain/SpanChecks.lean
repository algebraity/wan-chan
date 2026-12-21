import sl3_F_2.multiset_floor_chain.SpanGeometry
namespace Sl3Rank.Sl3
open Bits Matrix

def spanEqOK (B C : List ℕ) : Bool :=
  B.all (fun n => decide (reduce (echelon 8 C) n = 0)) &&
  C.all (fun n => decide (reduce (echelon 8 B) n = 0))

theorem vec_mem_spanL_of_reduce_zero (B : List ℕ) (n : ℕ)
    (h : reduce (echelon 8 B) n = 0) : vec 8 n ∈ spanL 8 B := by
  have hm := reduce_sub_mem 8 (echelon 8 B) n
  rw [h,vec_zero,zero_sub,echelon_spanL] at hm
  exact (Submodule.neg_mem_iff (spanL 8 B)).1 hm

theorem spanL_eq_of_span_check (B C : List ℕ) (h : spanEqOK B C = true) :
    spanL 8 B = spanL 8 C := by
  simp only [spanEqOK,Bool.and_eq_true] at h
  apply le_antisymm
  · apply spanL_le_iff.2
    intro n hn
    exact vec_mem_spanL_of_reduce_zero C n (of_decide_eq_true (List.all_eq_true.1 h.1 n hn))
  · apply spanL_le_iff.2
    intro n hn
    exact vec_mem_spanL_of_reduce_zero B n (of_decide_eq_true (List.all_eq_true.1 h.2 n hn))

theorem live3_eq_of_span_check {r : ℕ} (f : Fin r → Fin 8 → F2)
    (a b c x y z : ℕ) (he : spanEqOK [a,b,c] [x,y,z] = true) :
    live3F f (vec 8 a) (vec 8 b) (vec 8 c) = live3F f (vec 8 x) (vec 8 y) (vec 8 z) := by
  rw [live3_eq_rows,live3_eq_rows]
  apply liveRows_span_eq
  rw [span_rows_three,span_rows_three]
  exact spanL_eq_of_span_check _ _ he
end Sl3Rank.Sl3
#print axioms Sl3Rank.Sl3.spanL_eq_of_span_check
