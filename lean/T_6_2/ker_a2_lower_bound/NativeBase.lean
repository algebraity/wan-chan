import T_6_2.ker_a2_lower_bound.Support
import T_6_2.square_zero_pencil_bound.Pencil
import T_6_2.unit_first_form_normalization.Unit

open scoped BigOperators
namespace TanukiT62.NativeBase
open UnitFirstForm RestrictionSupport
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

def minorMasks : Fin 12 → Fin 64 := ![1,2,3,8,9,10,11,24,25,26,27,56]
def width : Fin 12 → Nat := ![6,5,6,3,6,5,6,3,6,5,6,3]
def inverseColumns : Fin 12 → Fin 6 → Nat := ![![1,2,4,8,16,32],![1,2,4,8,16,0],![63,62,60,56,48,32],![1,2,4,0,0,0],![9,18,36,8,16,32],![21,10,20,8,16,0],![23,46,28,56,48,32],![7,6,4,0,0,0],![25,50,36,8,16,32],![29,26,20,8,16,0],![7,14,28,56,48,32],![3,6,4,0,0,0]]
def minorRows (m : Fin 12) (i : Fin (width m)) : Fin 6 :=
  ⟨6-width m+i.val, by
    have hh : ∀ m : Fin 12, width m ≤ 6 := by decide
    have hi := i.isLt
    have hm := hh m
    omega⟩
def minorCols (m : Fin 12) (i : Fin (width m)) : Fin 6 :=
  ⟨i.val, by
    have hh : ∀ m : Fin 12, width m ≤ 6 := by decide
    have hi := i.isLt
    have hm := hh m
    omega⟩
def minorInverse (m : Fin 12) : Matrix (Fin (width m)) (Fin (width m)) F2 :=
  fun i j => if (inverseColumns m (minorCols m j)).testBit i.val then 1 else 0

theorem minor_checked : ∀ m : Fin 12,
    (Contraction.matrix (mask (minorMasks m))).submatrix (minorRows m) (minorCols m) *
      minorInverse m = 1 := by
  intro m
  fin_cases m <;> decide +kernel

theorem minor_lower (m : Fin 12) : width m ≤ (Contraction.matrix (mask (minorMasks m))).rank :=
  Contraction.minor_rank_lower _ _ _ _ (minor_checked m)

def minorIndex : Fin 2 → Fin 7 → Fin 3 → Fin 12 := ![![![1,3,5],![0,3,4],![2,3,6],![0,1,2],![4,1,6],![0,5,6],![2,5,4]],![![1,7,9],![0,7,8],![2,7,10],![0,1,2],![8,1,10],![0,9,10],![2,9,8]]]
def inputMask (z : Fin 2) (h : Fin 7) (q : Fin 3) : Fin 64 := minorMasks (minorIndex z h q)
def baseMask : Fin 2 → Fin 3 → Fin 64 := ![![1,2,8],![1,2,24]]
def coordinatesFirst (z : Fin 2) (a : Vec) : Fin 3 → F2 :=
  fun i => linearEval a (mask (baseMask z i))
def firstOnPlane (z : Fin 2) (h : Fin 7) (a : Vec) : Fin 2 → F2 :=
  fun j => planeCoefficient (coordinatesFirst z a) h j

def qEval (c : Fin 2 → F2) (q : Fin 3) : F2 :=
  if q = 0 then c 0 else if q = 1 then c 1 else c 0+c 1

theorem input_evaluation : ∀ (z : Fin 2) (h : Fin 7) (q : Fin 3) (a : Vec),
    linearEval a (mask (inputMask z h q)) = qEval (firstOnPlane z h a) q := by
  intro z h q a
  obtain ⟨m,hm⟩ := masks_surjective a
  rw [← hm]
  clear hm a
  revert m
  fin_cases z <;> fin_cases h <;> fin_cases q <;> decide +kernel

theorem firstOnPlane_support (z : Fin 2) (h : Fin 7) (a : Vec) :
    (∃ j : Fin 2, firstOnPlane z h a j ≠ 0) ↔
    firstOnPlane z h a 0 ≠ 0 ∨ firstOnPlane z h a 1 ≠ 0 := by
  constructor
  · rintro ⟨j,hj⟩
    fin_cases j
    · exact Or.inl hj
    · exact Or.inr hj
  · rintro (h0|h1)
    · exact ⟨0,h0⟩
    · exact ⟨1,h1⟩

#print axioms minor_checked
#print axioms minor_lower
#print axioms input_evaluation
end
end TanukiT62.NativeBase
