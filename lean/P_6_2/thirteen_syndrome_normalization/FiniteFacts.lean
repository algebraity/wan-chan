import P_6_2.thirteen_syndrome_normalization.Interfaces

open scoped BigOperators
namespace TanukiP62.ThirteenSyndrome
open DistinctOutputProfile BooleanField
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev LabelWord := Fin 256

def b2Points : Fin 6 → LabelWord := ![1,73,146,170,219,255]
def b3Points : Fin 26 → LabelWord := ![1,2,3,44,52,73,88,92,102,104,116,127,128,141,146,157,170,177,185,197,204,209,219,229,233,255]
def b2 : Finset LabelWord := Finset.univ.image b2Points
def b3 : Finset LabelWord := Finset.univ.image b3Points

def labelLower (q : LabelWord) : Nat := savedLower ⟨(q.val-1)%255,Nat.mod_lt _ (by decide)⟩

theorem b2_binding : ∀ q : LabelWord,q ∈ b2 ↔ q≠0 ∧ labelLower q≤2 := by
  decide +kernel

theorem b3_binding : ∀ q : LabelWord,q ∈ b3 ↔ q≠0 ∧ labelLower q≤3 := by
  decide +kernel

theorem b2_card : b2.card=6 := by decide +kernel

theorem b3_card : b3.card=26 := by decide +kernel

def linePlane : Finset LabelWord := {0,73,146,219}
def uniqueLine : Finset LabelWord := {73,146,219}

theorem unique_line_indices : ∀ i j : Fin 6,i≠j → xorWord (b2Points i) (b2Points j) ∈ b2 →
    ({b2Points i,b2Points j,xorWord (b2Points i) (b2Points j)} : Finset LabelWord)=uniqueLine := by
  decide +kernel

theorem unique_line (a b : LabelWord) (ha : a ∈ b2) (hb : b ∈ b2)
    (hab : a≠b) (hc : xorWord a b ∈ b2) :
    ({a,b,xorWord a b} : Finset LabelWord)=uniqueLine := by
  obtain ⟨i,_,hi⟩ := Finset.mem_image.mp ha
  obtain ⟨j,_,hj⟩ := Finset.mem_image.mp hb
  subst a b
  exact unique_line_indices i j (by intro h;apply hab;rw [h]) hc

def pairCoset (x a b : LabelWord) : Finset LabelWord :=
  {x,xorWord x a,xorWord x b,xorWord (xorWord x a) b}
def lineCoset (x : LabelWord) : Finset LabelWord :=
  {x,xorWord x 73,xorWord x 146,xorWord x 219}

theorem b2_coset_bound : ∀ (i j : Fin 6),i≠j → ∀ x : LabelWord,
    ((pairCoset x (b2Points i) (b2Points j)).filter (fun q => q ∈ b3)).card≤3 := by
  decide +kernel

theorem outside_line_coset_bound : ∀ x : LabelWord,x ∉ linePlane →
    ((lineCoset x).filter (fun q => q ∈ b3)).card≤1 := by
  decide +kernel

def odd (r q : LabelWord) : Bool :=
  (List.ofFn fun i : Fin 8 => Nat.testBit (r.val &&& q.val) i.val).foldl Bool.xor false

theorem odd_field (r q : LabelWord) :
    value (odd r q)=∑ i : Fin 8,decodeWord r i*decodeWord q i := by
  unfold odd
  rw [fold_is_sum]
  simp only [value,Bool.false_eq_true,ite_false,zero_add,List.map_ofFn,List.sum_ofFn]
  apply Finset.sum_congr rfl
  intro i _
  change value (Nat.testBit (r.val &&& q.val) i.val)=_
  rw [Nat.testBit_and]
  exact and_is_multiplication _ _

theorem odd_slice_bound : ∀ r : LabelWord,(b3.filter (fun q => odd r q=true)).card≤16 := by
  decide +kernel

#print axioms b2_binding
#print axioms b3_binding
#print axioms b2_card
#print axioms unique_line
#print axioms b2_coset_bound
#print axioms outside_line_coset_bound
#print axioms odd_field
#print axioms odd_slice_bound
end
end TanukiP62.ThirteenSyndrome
