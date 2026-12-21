import T_7_2.ordinary_pair_transformations.Semantics
import Mathlib.Algebra.CharP.Two
import Mathlib.Tactic

namespace TanukiT72.PairTransformations
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev Slot := Fin 3

def Shared (slot : Slot) (x y : Term) : Prop :=
  match slot.val with
  | 0 => x.first = y.first
  | 1 => x.second = y.second
  | _ => x.output = y.output

def flipFirst (x y : Term) : Term × Term :=
  (⟨x.first, x.second, x.output + y.output⟩,
   ⟨x.first, x.second + y.second, y.output⟩)
def flipSecond (x y : Term) : Term × Term :=
  (⟨x.first, x.second, x.output + y.output⟩,
   ⟨x.first + y.first, x.second, y.output⟩)
def flipOutput (x y : Term) : Term × Term :=
  (⟨x.first, x.second + y.second, x.output⟩,
   ⟨x.first + y.first, y.second, x.output⟩)
def flip (slot : Slot) (x y : Term) : Term × Term :=
  match slot.val with
  | 0 => flipFirst x y
  | 1 => flipSecond x y
  | _ => flipOutput x y

def reverseFlip (slot : Slot) (x y : Term) : Term × Term :=
  let z := flip slot y x
  (z.2, z.1)

theorem scalar_flip : ∀ a b c d e : F2,
    a*b*c + a*d*e = a*b*(c+e) + a*(b+d)*e := by decide

theorem flip_first_preserves (x y : Term) (h : x.first = y.first) :
    Equivalent [x,y] [(flipFirst x y).1, (flipFirst x y).2] := by
  intro i j k
  have hh := congrFun h.symm i
  simp only [coefficientSum, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
    add_zero, coefficient, flipFirst, Pi.add_apply]
  rw [hh]
  exact scalar_flip _ _ _ _ _

theorem flip_second_preserves (x y : Term) (h : x.second = y.second) :
    Equivalent [x,y] [(flipSecond x y).1, (flipSecond x y).2] := by
  intro i j k
  have hh := congrFun h.symm j
  simp only [coefficientSum, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
    add_zero, coefficient, flipSecond, Pi.add_apply]
  rw [hh]
  convert scalar_flip (x.second j) (x.first i) (x.output k) (y.first i) (y.output k) using 1 <;> ring

theorem flip_output_preserves (x y : Term) (h : x.output = y.output) :
    Equivalent [x,y] [(flipOutput x y).1, (flipOutput x y).2] := by
  intro i j k
  have hh := congrFun h.symm k
  simp only [coefficientSum, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
    add_zero, coefficient, flipOutput, Pi.add_apply]
  rw [hh]
  convert scalar_flip (x.output k) (x.first i) (x.second j) (y.first i) (y.second j) using 1 <;> ring

theorem flip_preserves (slot : Slot) (x y : Term) (h : Shared slot x y) :
    Equivalent [x,y] [(flip slot x y).1, (flip slot x y).2] := by
  fin_cases slot
  · exact flip_first_preserves x y h
  · exact flip_second_preserves x y h
  · exact flip_output_preserves x y h

theorem shared_symm {slot : Slot} {x y : Term} (h : Shared slot x y) : Shared slot y x := by
  fin_cases slot <;> exact h.symm

theorem reverse_flip_preserves (slot : Slot) (x y : Term) (h : Shared slot x y) :
    Equivalent [x,y] [(reverseFlip slot x y).1, (reverseFlip slot x y).2] := by
  intro i j k
  calc
    _ = coefficientSum [y,x] i j k := by simp [coefficientSum]; ac_rfl
    _ = coefficientSum [(flip slot y x).1, (flip slot y x).2] i j k :=
      flip_preserves slot y x (shared_symm h) i j k
    _ = _ := by simp [coefficientSum, reverseFlip]; ac_rfl

theorem vec_add_cancel (a b : Vec) : a + b + b = a := by
  funext i
  change a i + b i + b i = a i
  rw [add_assoc, CharTwo.add_self_eq_zero, add_zero]
theorem vec_left_cancel (a b : Vec) : a + (a + b) = b := by
  funext i
  change a i + (a i + b i) = b i
  rw [← add_assoc, CharTwo.add_self_eq_zero, zero_add]

theorem flip_involution (slot : Slot) (x y : Term) (h : Shared slot x y) :
    flip slot (flip slot x y).1 (flip slot x y).2 = (x,y) := by
  fin_cases slot <;> cases x <;> cases y <;>
    simp_all [Shared, flip, flipFirst, flipSecond, flipOutput, vec_add_cancel, vec_left_cancel]

theorem reverse_flip_involution (slot : Slot) (x y : Term) (h : Shared slot x y) :
    reverseFlip slot (reverseFlip slot x y).1 (reverseFlip slot x y).2 = (x,y) := by
  fin_cases slot <;> cases x <;> cases y <;>
    simp_all [Shared, reverseFlip, flip, flipFirst, flipSecond, flipOutput,
      vec_add_cancel, vec_left_cancel]

#print axioms scalar_flip
#print axioms flip_preserves
#print axioms reverse_flip_preserves
#print axioms flip_involution
#print axioms reverse_flip_involution
end
end TanukiT72.PairTransformations
