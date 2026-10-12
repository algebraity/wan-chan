import P_6_2.output_profile_distinct_rows.Data

namespace TanukiP62.DistinctOutputProfile
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def allowedTwo (q : Nat) : Bool := decide (q ∈ weightTwoArray.toList)
def allowedThree (q : Nat) : Bool := decide (q ∈ weightAtMostThreeArray.toList)
def onLine (q : Nat) : Bool := decide (q ∈ uniqueLineArray.toList)
def isolated (q : Nat) : Bool := decide (q ∈ isolatedArray.toList)
def weightTwo (i : Fin 6) : Nat := weightTwoArray[i.val]!
def basisWord (i : Fin 3) (j : Fin 4) : Nat := (basisArray[i.val]!)[j.val]!
def combination (i : Fin 3) (a : Fin 16) : Nat :=
  Nat.xor (Nat.xor (if a.val % 2=1 then basisWord i 0 else 0)
    (if (a.val/2) % 2=1 then basisWord i 1 else 0))
    (Nat.xor (if (a.val/4) % 2=1 then basisWord i 2 else 0)
      (if (a.val/8) % 2=1 then basisWord i 3 else 0))
def cosetCount (i : Fin 3) (t : Fin 256) : Nat :=
  ((span i).toList.filter (fun p => allowedThree (Nat.xor t.val p))).length

theorem lower_table_binding : ∀ i : Fin 255, savedLower i=(OutputQuotientSupport.bound i).lower := by
  unfold savedLower savedLowerArray OutputQuotientSupport.bound OutputQuotientSupport.boundArray
  decide +kernel

theorem lower_classes : ∀ i : Fin 255,
    2 ≤ savedLower i ∧
    (allowedTwo (i.val+1)=true ↔ savedLower i≤2) ∧
    (allowedThree (i.val+1)=true ↔ savedLower i≤3) := by
  unfold savedLower savedLowerArray allowedTwo allowedThree weightTwoArray weightAtMostThreeArray
  decide +kernel

theorem unique_line : ∀ a b c : Fin 6, a≠b → b≠c → a≠c →
    Nat.xor (weightTwo a) (weightTwo b)=weightTwo c →
      onLine (weightTwo a)=true ∧ onLine (weightTwo b)=true ∧ onLine (weightTwo c)=true := by
  unfold weightTwo weightTwoArray onLine uniqueLineArray
  decide +kernel

theorem isolated_partition : ∀ q : Fin 256, allowedTwo q.val=true ↔
    onLine q.val=true ∨ isolated q.val=true := by
  unfold allowedTwo onLine isolated weightTwoArray uniqueLineArray isolatedArray
  decide +kernel

theorem span_scope : ∀ i : Fin 3,
    (span i).size=16 ∧ (span i).toList.Nodup ∧
    (∀ a : Fin 16, combination i a ∈ (span i).toList) ∧
    Function.Injective (combination i) := by
  unfold span spanArray combination basisWord basisArray Function.Injective
  decide +kernel

/-- Every actual eight-bit translate, not just chosen coset representatives. -/
theorem all_coset_bounds : ∀ i : Fin 3, ∀ t : Fin 256, cosetCount i t≤5 := by
  unfold cosetCount span spanArray allowedThree weightAtMostThreeArray
  decide +kernel

#print axioms lower_table_binding
#print axioms lower_classes
#print axioms unique_line
#print axioms span_scope
#print axioms all_coset_bounds
end TanukiP62.DistinctOutputProfile
