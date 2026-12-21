import T_7_2.rank_16_lower_bound.Averaging

open scoped BigOperators
namespace TanukiT72.InternalRank16
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def combination {n : Nat} (B : Fin n → Vec) (z : Coordinates n) : Vec := ∑ i : Fin n, z i • B i
def formCoordinates {n : Nat} (B : Fin n → Vec) (u : Vec) : Coordinates n :=
  fun i => linearEval u (B i)
def basisSupport {n r : Nat} (B : Fin n → Vec) (u : Fin r → Vec) : Nat :=
  coordinateSupport (fun s => formCoordinates B (u s))

theorem evaluation_combination {n : Nat} (B : Fin n → Vec) (u : Vec) (z : Coordinates n) :
    linearEval u (combination B z) = dot (formCoordinates B u) z := by
  simp only [linearEval, combination, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
    Finset.mul_sum, dot, formCoordinates, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ac_rfl

theorem covector_transport (P : Matrix (Fin 7) (Fin 7) F2) (u a : Vec) :
    linearEval (P.transpose.mulVec u) a = linearEval u (P.mulVec a) := by
  change (∑ i : Fin 7, (∑ j : Fin 7, P j i * u j) * a i) =
    ∑ j : Fin 7, u j * (∑ i : Fin 7, P j i * a i)
  simp only [Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  apply Finset.sum_congr rfl
  intro i _
  ac_rfl

theorem transport_exact {r : Nat}
    (P Q H : Matrix (Fin 7) (Fin 7) F2)
    (hc : ∀ i j k : Fin 7,
      (∑ p : Fin 7, ∑ q : Fin 7, ∑ o : Fin 7,
        P p i * Q q j * H k o * tensor p q o) = tensor i j k)
    (u v w : Fin r → Vec) (h : coefficientExact u v w) :
    coefficientExact (fun s => P.transpose.mulVec (u s))
      (fun s => Q.transpose.mulVec (v s)) (fun s => H.mulVec (w s)) := by
  intro i j k
  change (∑ s : Fin r,
    (∑ p : Fin 7, P p i * u s p) *
      (∑ q : Fin 7, Q q j * v s q) * (∑ o : Fin 7, H k o * w s o)) = _
  rw [← hc i j k]
  simp only [Finset.sum_mul, Finset.mul_sum]
  conv_rhs =>
    rw [Finset.sum_comm]
    arg 2
    ext q
    rw [Finset.sum_comm]
  conv_rhs => rw [Finset.sum_comm]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro o _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro q _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro p _
  rw [← h p q o, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro s _
  ac_rfl

theorem edge_support_bound {n m r : Nat}
    (B : Fin n → Vec) (C : Fin m → Vec) (P : Matrix (Fin 7) (Fin 7) F2)
    (h : NonzeroCoordinates n) (Z : Fin m → Coordinates n)
    (hz : ∀ j, dot h.val (Z j) = 0)
    (he : ∀ j, P.mulVec (C j) = combination B (Z j)) (u : Fin r → Vec) :
    basisSupport C (fun s => P.transpose.mulVec (u s)) ≤
      hyperplaneSupport (fun s => formCoordinates B (u s)) h := by
  classical
  let f : {s : Fin r // formCoordinates C (P.transpose.mulVec (u s)) ≠ 0} →
      {s : Fin r // KernelActive (formCoordinates B (u s)) h.val} := fun s =>
    ⟨s.val, by
      have hj : ∃ j : Fin m, linearEval (P.transpose.mulVec (u s.val)) (C j) ≠ 0 := by
        by_contra hn
        push_neg at hn
        apply s.property
        funext j
        exact hn j
      obtain ⟨j, hj⟩ := hj
      refine ⟨Z j, hz j, ?_⟩
      rw [← evaluation_combination, ← he j, ← covector_transport]
      exact hj⟩
  apply Fintype.card_le_of_injective f
  intro a b hab
  apply Subtype.ext
  exact congrArg (fun q : {s : Fin r // KernelActive (formCoordinates B (u s)) h.val} => q.val) hab

#print axioms evaluation_combination
#print axioms covector_transport
#print axioms transport_exact
#print axioms edge_support_bound
end
end TanukiT72.InternalRank16
