import sl3_F_2.minimal_restriction_live18.Strict
import sl3_F_2.plane65_radical_defect19.Replacement
import sl3_F_2.plane65_radical_defect19.Binary

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 1400000

/-- In any number of rows, a binary rank-one matrix has one common nonzero
column. This extends the two-row lemma without a finite dimension check. -/
theorem binary_rank_one_columns_equal_general {n t : Type*} [Fintype n] [Fintype t]
    (B : Matrix n t F2) (hrank : B.rank≤1) (s q : t)
    (hs : (fun i => B i s)≠0) (hq : (fun i => B i q)≠0) :
    (fun i => B i s)=(fun i => B i q) := by
  classical
  by_contra hne
  obtain ⟨i,hi⟩ : ∃ i,B i s≠B i q := by
    by_contra hn;push_neg at hn;exact hne (funext hn)
  have hu : ∃ j,B j s=1 := by
    by_contra hn;push_neg at hn
    apply hs;funext j
    rcases F2.eq_zero_or_eq_one (B j s) with h0 | h1
    · exact h0
    · exact (hn j h1).elim
  have hv : ∃ j,B j q=1 := by
    by_contra hn;push_neg at hn
    apply hq;funext j
    rcases F2.eq_zero_or_eq_one (B j q) with h0 | h1
    · exact h0
    · exact (hn j h1).elim
  obtain ⟨j,hd⟩ : ∃ j,B i s*B j q-B i q*B j s≠0 := by
    rcases F2.eq_zero_or_eq_one (B i s) with h0 | h1
    · have hq1 : B i q=1 := by
        rcases F2.eq_zero_or_eq_one (B i q) with hh | hh
        · exact (hi (h0.trans hh.symm)).elim
        · exact hh
      obtain ⟨j,hj⟩ := hu
      exact ⟨j,by simp [h0,hq1,hj]⟩
    · have hq0 : B i q=0 := by
        rcases F2.eq_zero_or_eq_one (B i q) with hh | hh
        · exact hh
        · exact (hi (h1.trans hh.symm)).elim
      obtain ⟨j,hj⟩ := hv
      exact ⟨j,by simp [h1,hq0,hj]⟩
  let P : Matrix (Fin 2) (Fin 2) F2 :=
    B.submatrix (fun k => if k=0 then i else j) (fun k => if k=0 then s else q)
  have hpdet : P.det≠0 := by simpa [P,Matrix.det_fin_two] using hd
  have hprank : P.rank=2 := by simpa only [Fintype.card_fin] using Matrix.rank_of_det_ne_zero hpdet
  have hsub : P.rank≤B.rank := Matrix.rank_submatrix_le B (fun k : Fin 2 => if k=0 then i else j)
    (fun k : Fin 2 => if k=0 then s else q)
  omega

end Sl3Rank
#print axioms Sl3Rank.binary_rank_one_columns_equal_general
