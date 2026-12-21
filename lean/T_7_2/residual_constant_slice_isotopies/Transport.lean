import T_7_2.residual_constant_slice_extraction.Extraction

open scoped BigOperators
namespace TanukiT72.ResidualConstantSliceIsotopies
noncomputable section
set_option maxHeartbeats 0
open ResidualConstantSliceExtraction

def pull {A I : Type*} [Fintype A] (M : Matrix A I F2) (v : A → F2) : I → F2 :=
  fun i => ∑ p, M p i*v p
def firstTransform {A B C I : Type*} [Fintype A]
    (M : Matrix A I F2) (T : A → B → C → F2) : I → B → C → F2 :=
  fun i j k => ∑ p, M p i*T p j k
def secondTransform {A B C J : Type*} [Fintype B]
    (M : Matrix B J F2) (T : A → B → C → F2) : A → J → C → F2 :=
  fun i j k => ∑ p, M p j*T i p k
def thirdTransform {A B C K : Type*} [Fintype C]
    (M : Matrix C K F2) (T : A → B → C → F2) : A → B → K → F2 :=
  fun i j k => ∑ p, M p k*T i j p
def transform {A B C I J K : Type*} [Fintype A] [Fintype B] [Fintype C]
    (M : Matrix A I F2) (N : Matrix B J F2) (P : Matrix C K F2)
    (T : A → B → C → F2) : I → J → K → F2 :=
  thirdTransform P (secondTransform N (firstTransform M T))

theorem exact_first {A B C I S : Type*} [Fintype A] [Fintype S]
    (M : Matrix A I F2) (T : A → B → C → F2)
    (u : S → A → F2) (v : S → B → F2) (w : S → C → F2) (h : Exact T u v w) :
    Exact (firstTransform M T) (fun s => pull M (u s)) v w := by
  intro i j k
  simp only [pull,firstTransform,Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro p _
  rw [← h p j k,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro s _
  ring

theorem exact_second {A B C J S : Type*} [Fintype B] [Fintype S]
    (M : Matrix B J F2) (T : A → B → C → F2)
    (u : S → A → F2) (v : S → B → F2) (w : S → C → F2) (h : Exact T u v w) :
    Exact (secondTransform M T) u (fun s => pull M (v s)) w := by
  intro i j k
  simp only [pull,secondTransform,Finset.mul_sum,Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro p _
  rw [← h i p k,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro s _
  ring

theorem exact_third {A B C K S : Type*} [Fintype C] [Fintype S]
    (M : Matrix C K F2) (T : A → B → C → F2)
    (u : S → A → F2) (v : S → B → F2) (w : S → C → F2) (h : Exact T u v w) :
    Exact (thirdTransform M T) u v (fun s => pull M (w s)) := by
  intro i j k
  simp only [pull,thirdTransform,Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro p _
  rw [← h i j p,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro s _
  ring

/-- The three factors are transported separately; the exact index set and number
    of summands are retained, including all zero and repeated terms. -/
theorem exact_transport {A B C I J K S : Type*}
    [Fintype A] [Fintype B] [Fintype C] [Fintype S]
    (M : Matrix A I F2) (N : Matrix B J F2) (P : Matrix C K F2)
    (T : A → B → C → F2) (u : S → A → F2) (v : S → B → F2)
    (w : S → C → F2) (h : Exact T u v w) :
    Exact (transform M N P T) (fun s => pull M (u s))
      (fun s => pull N (v s)) (fun s => pull P (w s)) :=
  exact_third P _ _ _ _ (exact_second N _ _ _ _ (exact_first M T u v w h))

#print axioms exact_first
#print axioms exact_second
#print axioms exact_third
#print axioms exact_transport
end
end TanukiT72.ResidualConstantSliceIsotopies
