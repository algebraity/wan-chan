import P_6_3.compact_support_averaging_lower_bound.Averaging

open scoped BigOperators
namespace TanukiP63.Support
noncomputable section
set_option maxHeartbeats 500000

theorem fullProduct_add_left (a a' b : VecIn) : fullProduct (a+a') b=fullProduct a b+fullProduct a' b := by
  ext k
  simp only [fullProduct,Pi.add_apply,add_mul,Finset.sum_add_distrib]

#print axioms fullProduct_add_left

theorem fullProduct_add_right (a b b' : VecIn) : fullProduct a (b+b')=fullProduct a b+fullProduct a b' := by
  ext k
  simp only [fullProduct,Pi.add_apply,mul_add,add_mul,Finset.sum_add_distrib]

#print axioms fullProduct_add_right

theorem fullProduct_scale_left (t : F3) (a b : VecIn) : fullProduct (t • a) b=t • fullProduct a b := by
  ext k
  simp only [fullProduct,Pi.smul_apply,smul_eq_mul]
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring

#print axioms fullProduct_scale_left

theorem fullProduct_scale_right (t : F3) (a b : VecIn) : fullProduct a (t • b)=t • fullProduct a b := by
  ext k
  simp only [fullProduct,Pi.smul_apply,smul_eq_mul]
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring

#print axioms fullProduct_scale_right

def leftMultiply (b : VecIn) : VecIn →ₗ[F3] VecOut :=
  { toFun := fun a => fullProduct a b,
    map_add' := fun a a' => fullProduct_add_left a a' b,
    map_smul' := fun t a => fullProduct_scale_left t a b }

#print axioms leftMultiply

def rightMultiply (a : VecIn) : VecIn →ₗ[F3] VecOut :=
  { toFun := fullProduct a,
    map_add' := fun b b' => fullProduct_add_right a b b',
    map_smul' := fun t b => fullProduct_scale_right t a b }

#print axioms rightMultiply

theorem vector_expand (a : VecIn) : a=∑ i : Fin 6,a i • (Pi.single i 1 : VecIn) := by
  ext j
  simp [Finset.sum_apply,Pi.single_apply,mul_ite]

#print axioms vector_expand

/-- An actual396coefficient identity of the input and output transforms. -/
def ProductTransport (p : Matrix (Fin 6) (Fin 6) F3) (q : Matrix (Fin 11) (Fin 11) F3) : Prop :=
  ∀ i j : Fin 6,fullProduct (p.mulVec (Pi.single i 1)) (p.mulVec (Pi.single j 1))=
    q.mulVec (fullProduct (Pi.single i 1) (Pi.single j 1))

/-- Bilinearity upgrades the finite coefficient identity to every genuine
pair of input polynomials, with no outside substitution theorem premise. -/
theorem linear_expand {M : Type*} [AddCommMonoid M] [Module F3 M]
    (f : VecIn →ₗ[F3] M) (a : VecIn) :
    f a=∑ i : Fin 6,a i • f (Pi.single i 1) := by
  calc
    f a=f (∑ i : Fin 6,a i • (Pi.single i 1 : VecIn)) := congrArg f (vector_expand a)
    _=∑ i : Fin 6,a i • f (Pi.single i 1) := by
      rw [map_sum]
      simp only [map_smul]

#print axioms linear_expand

theorem transported_product (p : Matrix (Fin 6) (Fin 6) F3)
    (q : Matrix (Fin 11) (Fin 11) F3) (ht : ProductTransport p q) (a b : VecIn) :
    fullProduct (p.mulVec a) (p.mulVec b)=q.mulVec (fullProduct a b) := by
  let lp : VecIn →ₗ[F3] VecIn := p.mulVecLin
  let lq : VecOut →ₗ[F3] VecOut := q.mulVecLin
  have outerLeft := linear_expand ((leftMultiply (p.mulVec b)).comp lp) a
  have outerRight := linear_expand (lq.comp (leftMultiply b)) a
  change fullProduct (p.mulVec a) (p.mulVec b)=_ at outerLeft
  change q.mulVec (fullProduct a b)=_ at outerRight
  rw [outerLeft,outerRight]
  apply Finset.sum_congr rfl
  intro i _
  apply congrArg (fun z : VecOut => a i • z)
  have innerLeft := linear_expand ((rightMultiply (p.mulVec (Pi.single i 1))).comp lp) b
  have innerRight := linear_expand (lq.comp (rightMultiply (Pi.single i 1))) b
  change fullProduct (p.mulVec (Pi.single i 1)) (p.mulVec b)=_ at innerLeft
  change q.mulVec (fullProduct (Pi.single i 1) b)=_ at innerRight
  change fullProduct (p.mulVec (Pi.single i 1)) (p.mulVec b)=q.mulVec (fullProduct (Pi.single i 1) b)
  rw [innerLeft,innerRight]
  apply Finset.sum_congr rfl
  intro j _
  exact congrArg (fun z : VecOut => b j • z) (ht i j)

#print axioms transported_product

/-- Precomposition by the actual input matrix, independently in both rows. -/
def inputTransport (p : Matrix (Fin 6) (Fin 6) F3) (u : VecIn) : VecIn :=
  fun i => ∑ j : Fin 6,u j*p j i

theorem eval_input_transport (p : Matrix (Fin 6) (Fin 6) F3) (u a : VecIn) :
    linearEval (inputTransport p u) a=linearEval u (p.mulVec a) := by
  unfold inputTransport linearEval
  change (∑ i : Fin 6,(∑ j : Fin 6,u j*p j i)*a i)=∑ j : Fin 6,u j*(∑ i : Fin 6,p j i*a i)
  simp_rw [Finset.sum_mul,Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  apply Finset.sum_congr rfl
  intro i _
  ring

theorem transport_formula {r : Nat} (p : Matrix (Fin 6) (Fin 6) F3)
    (inv : Matrix (Fin 11) (Fin 11) F3) (u v : Fin r → VecIn) (w : Fin r → VecOut) (a b : VecIn) :
    reconstructed (fun s => inputTransport p (u s)) (fun s => inputTransport p (v s))
      (fun s => inv.mulVec (w s)) a b=inv.mulVec (reconstructed u v w (p.mulVec a) (p.mulVec b)) := by
  ext k
  simp only [reconstructed,eval_input_transport]
  change (∑ s : Fin r,linearEval (u s) (p.mulVec a)*linearEval (v s) (p.mulVec b)*
    (∑ j : Fin 11,inv k j*w s j))=∑ j : Fin 11,inv k j*(∑ s : Fin r,
      linearEval (u s) (p.mulVec a)*linearEval (v s) (p.mulVec b)*w s j)
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  apply Finset.sum_congr rfl
  intro s _
  ring

theorem transport_exact {r : Nat} (p : Matrix (Fin 6) (Fin 6) F3)
    (q inv : Matrix (Fin 11) (Fin 11) F3) (ht : ProductTransport p q) (hi : inv*q=1)
    (u v : Fin r → VecIn) (w : Fin r → VecOut) (he : coefficientExact u v w) :
    coefficientExact (fun s => inputTransport p (u s)) (fun s => inputTransport p (v s))
      (fun s => inv.mulVec (w s)) := by
  apply coefficient_complete
  intro a b
  rw [transport_formula,coefficient_sound u v w he,transported_product p q ht,
    Matrix.mulVec_mulVec,hi,Matrix.one_mulVec]

theorem transported_support {r d : Nat} (p : Matrix (Fin 6) (Fin 6) F3)
    (u : Fin r → VecIn) (e : Fin d → VecIn) :
    count (fun s => inputTransport p (u s)) e=count u (fun a => p.mulVec (e a)) := by
  classical
  rw [count_eq_sum,count_eq_sum]
  apply Finset.sum_congr rfl
  intro s _
  have hh : Active (fun s => inputTransport p (u s)) e s ↔
      Active u (fun a => p.mulVec (e a)) s := by
    simp only [Active,eval_input_transport]
  simp only [hh]

/-- A seed lower bound valid for all ordinary exact formulas transports to
the actual explicit image list. Invertibility of p is not needed here. -/
theorem transport_lower {d : Nat} (p : Matrix (Fin 6) (Fin 6) F3)
    (q inv : Matrix (Fin 11) (Fin 11) F3) (ht : ProductTransport p q) (hi : inv*q=1)
    (e : Fin d → VecIn) (lower : Nat)
    (hl : ∀ (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut),coefficientExact u v w → lower≤count u e)
    (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut) (he : coefficientExact u v w) :
    lower≤count u (fun a => p.mulVec (e a)) := by
  have hh := hl _ _ _ (transport_exact p q inv ht hi u v w he)
  rwa [transported_support] at hh

#print axioms transported_product
#print axioms transport_exact
#print axioms transported_support
#print axioms transport_lower
end
end TanukiP63.Support
