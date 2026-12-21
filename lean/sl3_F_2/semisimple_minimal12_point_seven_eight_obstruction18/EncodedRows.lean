import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.CoefficientRows

namespace Sl3Rank.Sl3.Sem12SevenEightSlots
open Matrix Finset Bits
set_option maxHeartbeats 4000000

def packedCoefficientRow (q : Fin 12 → ℕ) (U V : Fin 12 → Fin 7 → ℕ)
    (h : Fin 4) (i k : Fin 8) : ℕ :=
  packBits 588 (fun s => if hs : s<588 then
    let z := slotEquiv.symm ⟨s,hs⟩
    (q z.1).testBit h.val && (U z.1 z.2.1).testBit i.val && (V z.1 z.2.2).testBit k.val
    else false)

/-- Boolean packed row generation has the exact original full-coordinate
coefficient meaning; future literal exports need only a packed equality. -/
theorem packedCoefficientRow_correct (q : Fin 12 → ℕ) (U V : Fin 12 → Fin 7 → ℕ)
    (h : Fin 4) (i k : Fin 8) (p : Fin 588) :
    bitF (packedCoefficientRow q U V h i k) p.val=
      coefficientValue (fun t => vec 4 (q t)) (fun t j => vec 8 (U t j))
        (fun t j => vec 8 (V t j)) h i k p := by
  unfold packedCoefficientRow bitF
  rw [testBit_packBits]
  simp only [decide_eq_true p.isLt,Bool.true_and,dite_eq_left p.isLt]
  let z := slotEquiv.symm p
  change (if (q z.1).testBit h.val && (U z.1 z.2.1).testBit i.val &&
      (V z.1 z.2.2).testBit k.val then 1 else 0)=
    (if (q z.1).testBit h.val then 1 else 0)*
      ((if (U z.1 z.2.1).testBit i.val then 1 else 0)*
        (if (V z.1 z.2.2).testBit k.val then 1 else 0))
  cases hq : (q z.1).testBit h.val <;> cases hU : (U z.1 z.2.1).testBit i.val <;>
    cases hV : (V z.1 z.2.2).testBit k.val <;> simp

def tensorIndex : (Fin 4 × Fin 8 × Fin 8) ≃ Fin 256 :=
  (Equiv.prodCongr (Equiv.refl _) finProdFinEquiv).trans finProdFinEquiv

theorem tensorIndex_value (h : Fin 4) (i k : Fin 8) :
    (tensorIndex (h,i,k)).val=64*h.val+8*i.val+k.val := by
  change k.val+8*i.val+64*h.val=64*h.val+8*i.val+k.val
  omega

def packedSourceRows (q : Fin 12 → ℕ) (U V : Fin 12 → Fin 7 → ℕ) : List ℕ :=
  List.ofFn (fun r : Fin 256 => let z := tensorIndex.symm r
    packedCoefficientRow q U V z.1 z.2.1 z.2.2)

def packedSourceRhs (target : ℕ) : List ℕ :=
  List.ofFn (fun r : Fin 256 => if target.testBit r.val then 1 else 0)

def literalTarget256 (target : ℕ) : Tensor3 (Fin 4) (Fin 8) (Fin 8) :=
  fun h i k => bitF target (64*h.val+8*i.val+k.val)

theorem getD_ofFn_fin {n : ℕ} (f : Fin n → ℕ) (p : Fin n) :
    (List.ofFn f).getD p.val 0=f p := by
  simp [List.getD_eq_getElem?_getD,p.isLt]

theorem packedSourceRows_get (q : Fin 12 → ℕ) (U V : Fin 12 → Fin 7 → ℕ)
    (h : Fin 4) (i k : Fin 8) :
    (packedSourceRows q U V).getD (64*h.val+8*i.val+k.val) 0=packedCoefficientRow q U V h i k := by
  rw [← tensorIndex_value h i k]
  unfold packedSourceRows
  rw [getD_ofFn_fin]
  simp only [Equiv.symm_apply_apply]

theorem packedSourceRhs_get (target : ℕ) (h : Fin 4) (i k : Fin 8) :
    bitF ((packedSourceRhs target).getD (64*h.val+8*i.val+k.val) 0) 0=
      literalTarget256 target h i k := by
  rw [← tensorIndex_value h i k]
  unfold packedSourceRhs
  rw [getD_ofFn_fin]
  unfold literalTarget256
  rw [← tensorIndex_value h i k]
  cases ht : target.testBit (tensorIndex (h,i,k)).val <;> simp [bitF,ht]

/-- A complete source-row semantic bridge from packed Boolean generation.
It eliminates repeated field-level finite coefficient checks per case. -/
theorem packed_full_rows_good (q : Fin 12 → ℕ) (U V : Fin 12 → Fin 7 → ℕ) (target : ℕ) :
    FullRowsGood (fun t => vec 4 (q t)) (fun t j => vec 8 (U t j))
      (fun t j => vec 8 (V t j)) (literalTarget256 target)
      (packedSourceRows q U V) (packedSourceRhs target) := by
  refine ⟨by simp only [packedSourceRows,List.length_ofFn],
    by simp only [packedSourceRhs,List.length_ofFn],?_⟩
  intro h i k
  constructor
  · intro p
    rw [packedSourceRows_get]
    exact packedCoefficientRow_correct q U V h i k p
  · exact packedSourceRhs_get target h i k

end Sl3Rank.Sl3.Sem12SevenEightSlots
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.packedCoefficientRow_correct
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.tensorIndex_value
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.getD_ofFn_fin
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.packedSourceRows_get
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.packedSourceRhs_get
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.packed_full_rows_good
