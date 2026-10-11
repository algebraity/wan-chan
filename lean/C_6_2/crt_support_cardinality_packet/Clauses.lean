import C_6_2.encoding_semantics.Gates
import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Fin

namespace TanukiC62.CRTCardinality
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

abbrev Word := Fin 64

def bit (word : Word) (i : Fin 6) : Bool := word.val.testBit i.val

def dualMember (word : Word) : Bool := decide (word.val ∈ [21,42,63])

/-- Exactly the six blocking literals followed by the indicator literal. -/
def membershipClause (word target : Word) (indicator : Bool) : Bool :=
    ((List.finRange 6).any (fun i => if bit target i then !(bit word i) else bit word i)) ||
      (if dualMember target then indicator else !indicator)

def membershipCNF (word : Word) (indicator : Bool) : Bool :=
    (List.finRange 64).all (fun target => membershipClause word target indicator)

theorem membership_exact : ∀ word : Word, ∀ indicator : Bool,
    membershipCNF word indicator = true ↔ indicator = dualMember word := by decide

def subsets9 : List (List (Fin 11)) := [[0,1,2,3,4,5,6,7,8],[0,1,2,3,4,5,6,7,9],[0,1,2,3,4,5,6,7,10],[0,1,2,3,4,5,6,8,9],[0,1,2,3,4,5,6,8,10],[0,1,2,3,4,5,6,9,10],[0,1,2,3,4,5,7,8,9],[0,1,2,3,4,5,7,8,10],[0,1,2,3,4,5,7,9,10],[0,1,2,3,4,5,8,9,10],[0,1,2,3,4,6,7,8,9],[0,1,2,3,4,6,7,8,10],[0,1,2,3,4,6,7,9,10],[0,1,2,3,4,6,8,9,10],[0,1,2,3,4,7,8,9,10],[0,1,2,3,5,6,7,8,9],[0,1,2,3,5,6,7,8,10],[0,1,2,3,5,6,7,9,10],[0,1,2,3,5,6,8,9,10],[0,1,2,3,5,7,8,9,10],[0,1,2,3,6,7,8,9,10],[0,1,2,4,5,6,7,8,9],[0,1,2,4,5,6,7,8,10],[0,1,2,4,5,6,7,9,10],[0,1,2,4,5,6,8,9,10],[0,1,2,4,5,7,8,9,10],[0,1,2,4,6,7,8,9,10],[0,1,2,5,6,7,8,9,10],[0,1,3,4,5,6,7,8,9],[0,1,3,4,5,6,7,8,10],[0,1,3,4,5,6,7,9,10],[0,1,3,4,5,6,8,9,10],[0,1,3,4,5,7,8,9,10],[0,1,3,4,6,7,8,9,10],[0,1,3,5,6,7,8,9,10],[0,1,4,5,6,7,8,9,10],[0,2,3,4,5,6,7,8,9],[0,2,3,4,5,6,7,8,10],[0,2,3,4,5,6,7,9,10],[0,2,3,4,5,6,8,9,10],[0,2,3,4,5,7,8,9,10],[0,2,3,4,6,7,8,9,10],[0,2,3,5,6,7,8,9,10],[0,2,4,5,6,7,8,9,10],[0,3,4,5,6,7,8,9,10],[1,2,3,4,5,6,7,8,9],[1,2,3,4,5,6,7,8,10],[1,2,3,4,5,6,7,9,10],[1,2,3,4,5,6,8,9,10],[1,2,3,4,5,7,8,9,10],[1,2,3,4,6,7,8,9,10],[1,2,3,5,6,7,8,9,10],[1,2,4,5,6,7,8,9,10],[1,3,4,5,6,7,8,9,10],[2,3,4,5,6,7,8,9,10]]

def subsets3 : List (List (Fin 11)) := [[0,1,2],[0,1,3],[0,1,4],[0,1,5],[0,1,6],[0,1,7],[0,1,8],[0,1,9],[0,1,10],[0,2,3],[0,2,4],[0,2,5],[0,2,6],[0,2,7],[0,2,8],[0,2,9],[0,2,10],[0,3,4],[0,3,5],[0,3,6],[0,3,7],[0,3,8],[0,3,9],[0,3,10],[0,4,5],[0,4,6],[0,4,7],[0,4,8],[0,4,9],[0,4,10],[0,5,6],[0,5,7],[0,5,8],[0,5,9],[0,5,10],[0,6,7],[0,6,8],[0,6,9],[0,6,10],[0,7,8],[0,7,9],[0,7,10],[0,8,9],[0,8,10],[0,9,10],[1,2,3],[1,2,4],[1,2,5],[1,2,6],[1,2,7],[1,2,8],[1,2,9],[1,2,10],[1,3,4],[1,3,5],[1,3,6],[1,3,7],[1,3,8],[1,3,9],[1,3,10],[1,4,5],[1,4,6],[1,4,7],[1,4,8],[1,4,9],[1,4,10],[1,5,6],[1,5,7],[1,5,8],[1,5,9],[1,5,10],[1,6,7],[1,6,8],[1,6,9],[1,6,10],[1,7,8],[1,7,9],[1,7,10],[1,8,9],[1,8,10],[1,9,10],[2,3,4],[2,3,5],[2,3,6],[2,3,7],[2,3,8],[2,3,9],[2,3,10],[2,4,5],[2,4,6],[2,4,7],[2,4,8],[2,4,9],[2,4,10],[2,5,6],[2,5,7],[2,5,8],[2,5,9],[2,5,10],[2,6,7],[2,6,8],[2,6,9],[2,6,10],[2,7,8],[2,7,9],[2,7,10],[2,8,9],[2,8,10],[2,9,10],[3,4,5],[3,4,6],[3,4,7],[3,4,8],[3,4,9],[3,4,10],[3,5,6],[3,5,7],[3,5,8],[3,5,9],[3,5,10],[3,6,7],[3,6,8],[3,6,9],[3,6,10],[3,7,8],[3,7,9],[3,7,10],[3,8,9],[3,8,10],[3,9,10],[4,5,6],[4,5,7],[4,5,8],[4,5,9],[4,5,10],[4,6,7],[4,6,8],[4,6,9],[4,6,10],[4,7,8],[4,7,9],[4,7,10],[4,8,9],[4,8,10],[4,9,10],[5,6,7],[5,6,8],[5,6,9],[5,6,10],[5,7,8],[5,7,9],[5,7,10],[5,8,9],[5,8,10],[5,9,10],[6,7,8],[6,7,9],[6,7,10],[6,8,9],[6,8,10],[6,9,10],[7,8,9],[7,8,10],[7,9,10],[8,9,10]]

def positiveCountCNF (indicator : Fin 11 → Bool) : Bool :=
    subsets9.all (fun clause => clause.any indicator)

def negativeCountCNF (indicator : Fin 11 → Bool) : Bool :=
    subsets3.all (fun clause => clause.any (fun i => !indicator i))

def countTrue (indicator : Fin 11 → Bool) : Nat := (List.ofFn indicator).count true

def countFalse (indicator : Fin 11 → Bool) : Nat := (List.ofFn indicator).count false

 theorem positive_exact : ∀ indicator : Fin 11 → Bool,
    positiveCountCNF indicator = true ↔ 3 ≤ countTrue indicator := by decide

 theorem negative_exact : ∀ indicator : Fin 11 → Bool,
    negativeCountCNF indicator = true ↔ 9 ≤ countFalse indicator := by decide

 theorem clause_counts : (List.finRange 64).length = 64 ∧
    subsets9.length = 55 ∧ subsets3.length = 165 ∧
    11*64+subsets9.length+subsets3.length = 924 := by decide

 theorem subset_shapes :
    (∀ s ∈ subsets9, s.length = 9 ∧ s.Nodup) ∧
    (∀ s ∈ subsets3, s.length = 3 ∧ s.Nodup) := by decide

 theorem count_partition (indicator : Fin 11 → Bool) :
    countTrue indicator + countFalse indicator = 11 := by
   have hc (xs : List Bool) : xs.count true + xs.count false = xs.length := by
     induction xs with
     | nil => simp
     | cons b xs ih => cases b <;> simp_all [List.count_cons] <;> omega
   simpa [countTrue,countFalse] using hc (List.ofFn indicator)

 theorem packet_unsatisfiable (indicator : Fin 11 → Bool)
    (hp : positiveCountCNF indicator = true)
    (hn : negativeCountCNF indicator = true) : False := by
   have h1 := (positive_exact indicator).mp hp
   have h2 := (negative_exact indicator).mp hn
   have h3 := count_partition indicator
   omega

#print axioms membership_exact
#print axioms positive_exact
#print axioms negative_exact
#print axioms packet_unsatisfiable
end TanukiC62.CRTCardinality
