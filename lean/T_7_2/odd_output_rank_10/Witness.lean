import T_7_2.odd_output_rank_10.Core

open scoped BigOperators
namespace TanukiT72.OddOutputRankTen
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def inputMask (m : Nat) : Input := fun i => if m.testBit i.val then 1 else 0
def alpha : Fin 10 → Nat := ![1,4,5,16,1,2,8,10,32,2]
def beta : Fin 10 → Nat := ![2,8,10,2,32,1,4,5,1,16]
def gamma : Fin 10 → Fin 8 := ![3,6,2,4,4,3,6,2,4,4]
def witnessFirst (s : Fin 10) : Input := inputMask (alpha s)
def witnessSecond (s : Fin 10) : Input := inputMask (beta s)
def witnessOutput (s : Fin 10) : Output := mask (gamma s)
theorem witness_coefficient_exact : CoefficientExact witnessFirst witnessSecond witnessOutput :=
  by unfold CoefficientExact; decide +kernel

def formulaEval {S : Type*} [Fintype S] (u v : S → Input) (w : S → Output)
    (a b : Input) : Output := fun k =>
  ∑ s : S, (∑ i : Fin 6, u s i*a i)*(∑ j : Fin 6, v s j*b j)*w s k
def oddProduct (a b : Input) : Output := fun k =>
  ∑ i : Fin 6, ∑ j : Fin 6, a i*b j*tensor i j k
theorem coefficient_implies_bilinear {S : Type*} [Fintype S]
    (u v : S → Input) (w : S → Output) (h : CoefficientExact u v w) (a b : Input) :
    formulaEval u v w a b=oddProduct a b := by
  funext k
  change (∑ s : S, (∑ i : Fin 6, u s i*a i)*(∑ j : Fin 6, v s j*b j)*w s k)=_
  simp_rw [Finset.sum_mul,Finset.mul_sum]
  rw [Finset.sum_comm]
  simp_rw [Finset.sum_mul]
  simp_rw [Finset.sum_comm (s := (Finset.univ : Finset S))]
  change (∑ i : Fin 6, ∑ j : Fin 6, ∑ s : S, (u s i*a i*(v s j*b j))*w s k)=_
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  calc
    _ = a i*b j*(∑ s : S, u s i*v s j*w s k) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl; intro s _; ring
    _ = a i*b j*tensor i j k := by rw [h i j k]
theorem witness_all_input_pairs (a b : Input) :
    formulaEval witnessFirst witnessSecond witnessOutput a b=oddProduct a b :=
  coefficient_implies_bilinear _ _ _ witness_coefficient_exact a b

#print axioms witness_coefficient_exact
#print axioms coefficient_implies_bilinear
#print axioms witness_all_input_pairs
end
end TanukiT72.OddOutputRankTen
