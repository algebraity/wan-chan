import Sl3Rank.Sub3
import sl3_F_2.terminal_fano_identity.Main

namespace Sl3Rank.Sl3
open Finset Matrix Bits

theorem echelon_spanL (B : List ℕ) :
    spanL 8 ((echelon 8 B).map Prod.snd) = spanL 8 B := by
  have h := (echelon_good_span 8 B [] ⟨by simp,List.Pairwise.nil⟩).2
  simpa only [echelon,List.map_nil,List.append_nil] using h

theorem spanL_eq_of_echelon (B C : List ℕ) (h : echelon 8 B = echelon 8 C) :
    spanL 8 B = spanL 8 C := by
  rw [← echelon_spanL B,← echelon_spanL C,h]

theorem span_rows_three (x y z : ℕ) :
    Submodule.span F2 (Set.range (rowsL 3 [x,y,z])) = spanL 8 [x,y,z] := by
  have he : Set.range (rowsL 3 [x,y,z]) = {v | ∃ n ∈ [x,y,z],v = vec 8 n} := by
    ext v
    constructor
    · rintro ⟨i,rfl⟩
      fin_cases i
      · exact ⟨x,by simp,rfl⟩
      · exact ⟨y,by simp,rfl⟩
      · exact ⟨z,by simp,rfl⟩
    · rintro ⟨n,hn,rfl⟩
      simp only [List.mem_cons,List.not_mem_nil,or_false] at hn
      rcases hn with rfl | rfl | rfl
      · exact ⟨0,rfl⟩
      · exact ⟨1,rfl⟩
      · exact ⟨2,rfl⟩
  rw [he]
  rfl

theorem liveRows_span_eq {r k l : ℕ} (f : Fin r → Fin 8 → F2)
    (P : Matrix (Fin k) (Fin 8) F2) (Q : Matrix (Fin l) (Fin 8) F2)
    (h : Submodule.span F2 (Set.range P) = Submodule.span F2 (Set.range Q)) :
    liveRows f P = liveRows f Q := by
  unfold liveRows
  congr 1
  ext t
  simp only [mem_filter,mem_univ,true_and]
  constructor
  · rintro ⟨i,hi⟩
    by_contra hn
    push Not at hn
    have hv := vanish_span hn (P i) (h ▸ Submodule.subset_span (Set.mem_range_self i))
    exact hi hv
  · rintro ⟨i,hi⟩
    by_contra hn
    push Not at hn
    have hv := vanish_span hn (Q i) (h.symm ▸ Submodule.subset_span (Set.mem_range_self i))
    exact hi hv

theorem live3_eq_rows {r : ℕ} (f : Fin r → Fin 8 → F2) (x y z : ℕ) :
    live3F f (vec 8 x) (vec 8 y) (vec 8 z) = liveRows f (rowsL 3 [x,y,z]) := by
  unfold live3F liveRows
  congr 1
  ext t
  simp only [mem_filter,mem_univ,true_and]
  constructor
  · rintro (hx | hy | hz)
    · exact ⟨0,hx⟩
    · exact ⟨1,hy⟩
    · exact ⟨2,hz⟩
  · rintro ⟨i,hi⟩
    fin_cases i
    · exact Or.inl hi
    · exact Or.inr (Or.inl hi)
    · exact Or.inr (Or.inr hi)

/-- Equal kernel-computed echelon forms identify the actual live counts
of two3D generating triples; independence is unnecessary. -/
theorem live3_eq_of_echelon {r : ℕ} (f : Fin r → Fin 8 → F2)
    (a b c x y z : ℕ) (he : echelon 8 [a,b,c] = echelon 8 [x,y,z]) :
    live3F f (vec 8 a) (vec 8 b) (vec 8 c) = live3F f (vec 8 x) (vec 8 y) (vec 8 z) := by
  rw [live3_eq_rows,live3_eq_rows]
  apply liveRows_span_eq
  rw [span_rows_three,span_rows_three]
  exact spanL_eq_of_echelon _ _ he

end Sl3Rank.Sl3
#print axioms Sl3Rank.Sl3.live3_eq_of_echelon
