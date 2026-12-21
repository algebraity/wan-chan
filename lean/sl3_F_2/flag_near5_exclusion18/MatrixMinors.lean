import sl3_F_2.flag_near5_exclusion18.AffineRecovery

namespace Sl3Rank.BinaryMinor
open Matrix Finset
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

/-- Thirteen full seven-by-seven opposite slot matrices. -/
abbrev MatrixFamily (n : ℕ) := Fin 13 → Fin 7 → Fin 7 → Terms n

structure SlotMinor where
  term : Fin 13
  row0 : Fin 7
  row1 : Fin 7
  col0 : Fin 7
  col1 : Fin 7
deriving DecidableEq, Inhabited

def slotMinor {n : ℕ} (M : MatrixFamily n) (p : SlotMinor) : Terms n :=
  minor (M p.term p.row0 p.col0) (M p.term p.row0 p.col1)
    (M p.term p.row1 p.col0) (M p.term p.row1 p.col1)

def RankOneFamily {n : ℕ} (M : MatrixFamily n) (v : Fin n → F2) : Prop :=
  ∀ t,∃ a b : Fin 7 → F2,∀ i j,evaluate (M t i j) v=a i*b j

theorem rank_one_slot_minor {n : ℕ} (M : MatrixFamily n) (v : Fin n → F2)
    (h : RankOneFamily M v) (p : SlotMinor) : evaluate (slotMinor M p) v=0 := by
  obtain ⟨a,b,h⟩ := h p.term
  exact rank_one_minor _ _ _ _ v _ _ _ _ (h _ _) (h _ _) (h _ _) (h _ _)

def minorRows {n : ℕ} (M : MatrixFamily n) (indices : List SlotMinor) (i : ℕ) : Terms n :=
  slotMinor M (indices.getD i default)

/-- Full ordinary rank-one slot products contradict any checked constant-one
XOR of their substituted minors. No nonzero-factor or distinctness premise. -/
theorem rank_one_certificate_impossible {n : ℕ} (M : MatrixFamily n)
    (indices : List SlotMinor) (refs : List ℕ)
    (hcheck : normalize (combine (minorRows M indices) refs)={∅})
    (v : Fin n → F2) (h : RankOneFamily M v) : False := by
  exact contradiction_certificate (minorRows M indices) refs hcheck v
    (fun i _ => rank_one_slot_minor M v h _)

end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.rank_one_certificate_impossible
