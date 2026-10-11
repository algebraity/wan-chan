import T_6_2.ker_a2_lower_bound.NativeBase

open scoped BigOperators
namespace TanukiT62.NativeBase
open UnitFirstForm RestrictionSupport
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

theorem one_iff_nonzero : ∀ a : F2, a = 1 ↔ a ≠ 0 := by decide

theorem active_width {r : Nat} (u v w : Fin r → Vec) (he : coefficientExact u v w)
    (z : Fin 2) (h : Fin 7) (q : Fin 3) :
    width (minorIndex z h q) ≤ Fintype.card {s : Fin r //
      qEval (firstOnPlane z h (u s)) q ≠ 0} := by
  have hc := Contraction.contraction_rank_bound u v w he (mask (inputMask z h q))
  have hh := (minor_lower (minorIndex z h q)).trans hc
  simp only [input_evaluation, one_iff_nonzero] at hh
  exact hh

theorem averaging_lower {r : Nat} (u v w : Fin r → Vec) (he : coefficientExact u v w)
    (z : Fin 2) (h : Fin 7) (hh : h.val = 0 ∨ 3 ≤ h.val) :
    (if h.val = 0 then 7 else 9) ≤
      Fintype.card {s : Fin r // ∃ j : Fin 2, firstOnPlane z h (u s) j ≠ 0} := by
  have h0 := active_width u v w he z h 0
  have h1 := active_width u v w he z h 1
  have h2 := active_width u v w he z h 2
  change width (minorIndex z h 0) ≤ Fintype.card {s : Fin r // firstOnPlane z h (u s) 0 ≠ 0} at h0
  change width (minorIndex z h 1) ≤ Fintype.card {s : Fin r // firstOnPlane z h (u s) 1 ≠ 0} at h1
  change width (minorIndex z h 2) ≤ Fintype.card {s : Fin r // firstOnPlane z h (u s) 0 + firstOnPlane z h (u s) 1 ≠ 0} at h2
  have hs := three_contraction_support_sum (fun s => firstOnPlane z h (u s))
  have hr : ∀ (z : Fin 2) (h : Fin 7), (h.val = 0 ∨ 3 ≤ h.val) →
      (if h.val = 0 then 13 else 17) ≤
        width (minorIndex z h 0)+width (minorIndex z h 1)+width (minorIndex z h 2) := by decide
  have hb := hr z h hh
  have hx : Fintype.card {s : Fin r // ∃ j : Fin 2, firstOnPlane z h (u s) j ≠ 0} =
      Fintype.card {s : Fin r // firstOnPlane z h (u s) 0 ≠ 0 ∨ firstOnPlane z h (u s) 1 ≠ 0} := by
    simp_rw [firstOnPlane_support]
  rw [hx]
  split_ifs at hb ⊢ <;> omega

def pencilZ : Fin 4 → Fin 2 := ![0,1,0,1]
def pencilH : Fin 4 → Fin 7 := ![1,1,2,2]
def pencilUnit : Fin 4 → Fin 64 := ![1,1,3,3]
def pencilNil : Fin 4 → Fin 64 := ![8,24,8,24]
def pencilInverse : Fin 4 → Fin 64 := ![1,1,63,63]
def pencilNMask : Fin 4 → Fin 64 := ![8,24,56,8]
def pencilN (q : Fin 4) := Contraction.matrix (mask (pencilNMask q))
def pencilC (q : Fin 4) := Contraction.matrix (mask (pencilInverse q))
def pencilNIndex : Fin 4 → Fin 12 := ![3,7,11,3]

theorem pencil_square_zero : ∀ q : Fin 4, pencilN q * pencilN q = 0 := by
  intro q
  fin_cases q <;> decide +kernel

theorem pencil_unit_slice : ∀ q : Fin 4,
    pencilC q * Contraction.matrix (mask (pencilUnit q)) = 1 := by
  intro q
  fin_cases q <;> decide +kernel

theorem pencil_second_slice : ∀ q : Fin 4,
    pencilC q * Contraction.matrix (mask (pencilUnit q)+mask (pencilNil q)) = 1+pencilN q := by
  intro q
  fin_cases q <;> decide +kernel

theorem pencil_rank (q : Fin 4) : 3 ≤ (pencilN q).rank := by
  have hh := minor_lower (pencilNIndex q)
  have hm : ∀ q : Fin 4, minorMasks (pencilNIndex q) = pencilNMask q := by decide
  have hw : ∀ q : Fin 4, width (pencilNIndex q) = 3 := by decide
  rw [hm,hw] at hh
  exact hh

theorem pencil_support : ∀ (q : Fin 4) (a : Vec),
    (linearEval a (mask (pencilUnit q)) ≠ 0 ∨
     linearEval a (mask (pencilUnit q)+mask (pencilNil q)) ≠ 0) ↔
      ∃ j : Fin 2, firstOnPlane (pencilZ q) (pencilH q) a j ≠ 0 := by
  intro q a
  obtain ⟨m,hm⟩ := masks_surjective a
  rw [← hm]
  clear hm a
  revert m
  fin_cases q <;> decide +kernel

theorem postcompose_entries {r : Nat} (u v w : Fin r → Vec) (he : coefficientExact u v w)
    (C : Matrix (Fin 6) (Fin 6) F2) (a : Vec) (k j : Fin 6) :
    (∑ s : Fin r, linearEval (u s) a * v s j * C.mulVec (w s) k) =
      (C * Contraction.matrix a) k j := by
  simp only [Matrix.mul_apply, Matrix.mulVec, dotProduct]
  simp_rw [Contraction.contraction_entries u v w he, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro s _
  apply Finset.sum_congr rfl
  intro o _
  ac_rfl

theorem pencil_lower {r : Nat} (u v w : Fin r → Vec) (he : coefficientExact u v w)
    (q : Fin 4) : 9 ≤ Fintype.card {s : Fin r //
      ∃ j : Fin 2, firstOnPlane (pencilZ q) (pencilH q) (u s) j ≠ 0} := by
  have h0 : ∀ k j, (∑ s : Fin r, linearEval (u s) (mask (pencilUnit q)) * v s j *
      (pencilC q).mulVec (w s) k) = (1 : Matrix (Fin 6) (Fin 6) F2) k j := by
    intro k j
    rw [postcompose_entries u v w he, pencil_unit_slice]
  have h1 : ∀ k j, (∑ s : Fin r,
      linearEval (u s) (mask (pencilUnit q)+mask (pencilNil q)) * v s j *
      (pencilC q).mulVec (w s) k) = (1+pencilN q) k j := by
    intro k j
    rw [postcompose_entries u v w he, pencil_second_slice]
  have hb := SquareZeroPencil.pencil_active_bound (pencilN q) (pencil_square_zero q)
    (fun s => linearEval (u s) (mask (pencilUnit q)))
    (fun s => linearEval (u s) (mask (pencilUnit q)+mask (pencilNil q)))
    v (fun s => (pencilC q).mulVec (w s)) h0 h1
  simp only [pencil_support] at hb
  have hn := pencil_rank q
  omega

theorem all_plane_lower {r : Nat} (u v w : Fin r → Vec) (he : coefficientExact u v w)
    (z : Fin 2) (h : Fin 7) : (if h.val = 0 then 7 else 9) ≤
      Fintype.card {s : Fin r // ∃ j : Fin 2, firstOnPlane z h (u s) j ≠ 0} := by
  fin_cases h
  · exact averaging_lower u v w he z 0 (Or.inl rfl)
  · fin_cases z
    · exact pencil_lower u v w he 0
    · exact pencil_lower u v w he 1
  · fin_cases z
    · exact pencil_lower u v w he 2
    · exact pencil_lower u v w he 3
  · exact averaging_lower u v w he z 3 (Or.inr (by decide))
  · exact averaging_lower u v w he z 4 (Or.inr (by decide))
  · exact averaging_lower u v w he z 5 (Or.inr (by decide))
  · exact averaging_lower u v w he z 6 (Or.inr (by decide))

theorem base_support_at_least_eleven {r : Nat} (u v w : Fin r → Vec)
    (he : coefficientExact u v w) (z : Fin 2) :
    11 ≤ Fintype.card {s : Fin r // ∃ i : Fin 3, linearEval (u s) (mask (baseMask z i)) ≠ 0} := by
  exact three_space_support_lower (fun s => coordinatesFirst z (u s))
    (fun h => all_plane_lower u v w he z h)

#print axioms averaging_lower
#print axioms pencil_square_zero
#print axioms pencil_unit_slice
#print axioms pencil_second_slice
#print axioms pencil_lower
#print axioms base_support_at_least_eleven
end
end TanukiT62.NativeBase
