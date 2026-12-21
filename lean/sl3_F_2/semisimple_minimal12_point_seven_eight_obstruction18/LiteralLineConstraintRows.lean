import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LiteralFLAGLines

namespace Sl3Rank.Sl3.Sem12SevenEightLineRows
open Matrix Finset Bits MinimalLive Sem12SevenEightFLAGLines
set_option maxHeartbeats 6000000
set_option maxRecDepth 100000

/-- Code zero is unrestricted. The other seven codes use their full
three-dimensional annihilators in the physical four-space. -/
def lineAnnihilatorRows : Fin 8 → Fin 3 → ℕ :=
  ![![0,0,0],![2,4,8],![1,4,8],![3,4,8],
    ![1,2,8],![2,5,8],![1,6,8],![3,5,8]]

def physicalLineConstraintRow (p : Fin 3) (code : Fin 8) (s : Fin 3) : ℕ :=
  xorSel (lineAnnihilatorRows code s) (fun j=>(literalFLAG p).rows.getD j 0) 4

theorem line_annihilator_exact : ∀ (code : Fin 8) (u : Fin 4 → F2),
    (∀ s,vec 4 (lineAnnihilatorRows code s) ⬝ᵥu=0) ↔
      code=0 ∨ u=0 ∨ u=vec 4 code.val := by decide +kernel

theorem physical_line_rows_exact : ∀ p code s,
    vec 8 (physicalLineConstraintRow p code s)=
      vec 4 (lineAnnihilatorRows code s) ᵥ*FlagSlack.rows (literalFLAG p) := by
  decide +kernel

/-- Both sides concern the same full eight-coordinate vector. -/
theorem full_original_factor_line_rows_iff (p : Fin 3) (code : Fin 8)
    (v : Fin 8 → F2) :
    (∀ s,v ⬝ᵥvec 8 (physicalLineConstraintRow p code s)=0) ↔
      code=0 ∨ FlagSlack.rows (literalFLAG p)*ᵥv=0 ∨
        FlagSlack.rows (literalFLAG p)*ᵥv=vec 4 code.val := by
  rw [← line_annihilator_exact code (FlagSlack.rows (literalFLAG p)*ᵥv)]
  apply forall_congr'
  intro s
  rw [physical_line_rows_exact,dotProduct_comm,Matrix.dotProduct_mulVec]

/-- Eight base rows and three optional blocks of three physical line rows. -/
def originalConstraintRows (base : Fin 8 → ℕ) (points : Fin 3 → Fin 3)
    (codes : Fin 3 → Fin 8) (enabled : Fin 3 → Bool) : List ℕ :=
  List.ofFn base ++ List.ofFn (fun k : Fin 9 =>
    if enabled ⟨k.val/3,by omega⟩ then
      physicalLineConstraintRow (points ⟨k.val/3,by omega⟩)
        (codes ⟨k.val/3,by omega⟩) ⟨k.val%3,by omega⟩ else 0)

theorem original_constraint_rows_zero (base : Fin 8 → ℕ)
    (points : Fin 3 → Fin 3) (codes : Fin 3 → Fin 8) (enabled : Fin 3 → Bool)
    (v : Fin 8 → F2) (hbase : ∀ i,v ⬝ᵥvec 8 (base i)=0)
    (hlines : ∀ k,enabled k=true → codes k=0 ∨
      FlagSlack.rows (literalFLAG (points k))*ᵥv=0 ∨
      FlagSlack.rows (literalFLAG (points k))*ᵥv=vec 4 (codes k).val) :
    ∀ row∈originalConstraintRows base points codes enabled,v ⬝ᵥvec 8 row=0 := by
  intro row hrow
  rcases List.mem_append.1 hrow with h|h
  · obtain ⟨i,rfl⟩:=List.mem_ofFn.1 h
    exact hbase i
  · obtain ⟨i,rfl⟩:=List.mem_ofFn.1 h
    split_ifs with he
    · exact (full_original_factor_line_rows_iff _ _ v).2
        (hlines ⟨i.val/3,by omega⟩ he) ⟨i.val%3,by omega⟩
    · rw [vec_zero,dotProduct_zero]

end Sl3Rank.Sl3.Sem12SevenEightLineRows
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineRows.line_annihilator_exact
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineRows.physical_line_rows_exact
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineRows.full_original_factor_line_rows_iff
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineRows.original_constraint_rows_zero
