import T_7_2.alternating_output_coupling.Slices

open scoped BigOperators Matrix
namespace TanukiT72.OddOutputRankTen
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev Input := Fin 6 → F2
abbrev Output := Fin 3 → F2
def outputIndex (k : Fin 3) : Fin 7 := ⟨2*k.val+1, by omega⟩
def tensor (i j : Fin 6) (k : Fin 3) : F2 := if i.val+j.val=2*k.val+1 then 1 else 0
def CoefficientExact {S : Type*} [Fintype S] (u v : S → Input) (w : S → Output) : Prop :=
  ∀ i j : Fin 6, ∀ k : Fin 3, (∑ s : S, u s i * v s j * w s k) = tensor i j k
def mask (m : Fin 8) : Output := fun k => if m.val.testBit k.val then 1 else 0
theorem masks_surjective : ∀ c : Output, ∃ m : Fin 8, mask m = c := by decide +kernel
theorem masks_injective : Function.Injective mask := by decide +kernel
def word (c : Output) : Fin 8 := Classical.choose (masks_surjective c)
theorem word_correct (c : Output) : mask (word c) = c := Classical.choose_spec (masks_surjective c)
theorem mask_zero : mask 0 = 0 := by decide +kernel
theorem word_zero_iff (c : Output) : word c = 0 ↔ c = 0 := by
  constructor
  · intro h; rw [← word_correct c,h,mask_zero]
  · intro h; apply masks_injective; rw [word_correct,h,mask_zero]

def query (q : Fin 7) : Output := mask ⟨q.val+1, by omega⟩
def eval (q : Fin 7) (c : Output) : F2 := ∑ k : Fin 3, query q k * c k
def flag (q : Fin 7) (m : Fin 8) : Bool := decide (eval q (mask m) = 1)
def reverse (j : Fin 6) : Fin 6 := ⟨5-j.val, by omega⟩
def J : Matrix (Fin 6) (Fin 6) F2 := fun i j => if i.val+j.val=5 then 1 else 0
def op (q : Fin 7) : Matrix (Fin 6) (Fin 6) F2 := fun i j =>
  ∑ k : Fin 3, query q k * tensor i (reverse j) k

theorem reversal_involution : J*J=1 := by decide +kernel
theorem op_actual : ∀ q : Fin 7, op q = AlternatingOutputCoupling.slice q * J := by
  intro q; fin_cases q <;> decide +kernel
theorem op_rank (q : Fin 7) : (op q).rank = AlternatingOutputCoupling.sliceBound q := by
  have h1 := Matrix.rank_mul_le_left (AlternatingOutputCoupling.slice q) J
  have h2 := Matrix.rank_mul_le_left (op q) J
  rw [← op_actual q] at h1
  have he : op q * J = AlternatingOutputCoupling.slice q := by
    rw [op_actual,Matrix.mul_assoc,reversal_involution,Matrix.mul_one]
  rw [he] at h2
  have hr := AlternatingOutputCoupling.actual_slice_rank q
  omega

def N : Matrix (Fin 6) (Fin 6) F2 := fun i j => if j.val=i.val+2 then 1 else 0
theorem operators_actual : op 0=N*N ∧ op 1=N ∧ op 2=N+N*N ∧ op 3=1 ∧
    op 4=1+N*N ∧ op 5=1+N ∧ op 6=1+N+N*N ∧ N*N*N=0 := by decide +kernel
def unitInverse (q : Fin 7) : Matrix (Fin 6) (Fin 6) F2 :=
  match q.val with
  | 3 => 1
  | 4 => 1+N*N
  | 5 => 1+N+N*N
  | _ => 1+N
theorem unit_inverse : ∀ q : Fin 7, 3 ≤ q.val →
    op q * unitInverse q = 1 ∧ unitInverse q * op q = 1 := by decide +kernel
theorem nonunit_rows_zero : ∀ (q : Fin 7) (i j : Fin 6), q.val < 3 → 4 ≤ i.val → op q i j=0 := by
  intro q i j hq hi
  fin_cases q <;> fin_cases i <;> fin_cases j <;> norm_num [op,query,mask,tensor,reverse,unitInverse,N,Matrix.mul_apply,Fin.sum_univ_succ] at * <;> decide
theorem nonunit_cols_zero : ∀ (q : Fin 7) (i j : Fin 6), q.val < 3 → j.val < 2 → op q i j=0 := by
  intro q i j hq hj
  fin_cases q <;> fin_cases i <;> fin_cases j <;> norm_num [op,query,mask,tensor,reverse,unitInverse,N,Matrix.mul_apply,Fin.sum_univ_succ] at * <;> decide
theorem square_rows_zero : ∀ i j : Fin 6, 2 ≤ i.val → op 0 i j=0 := by
  intro i j hi
  fin_cases i <;> fin_cases j <;> norm_num [op,query,mask,tensor,reverse,Fin.sum_univ_succ] at * <;> decide
theorem square_cols_zero : ∀ i j : Fin 6, j.val < 4 → op 0 i j=0 := by
  intro i j hj
  fin_cases i <;> fin_cases j <;> norm_num [op,query,mask,tensor,reverse,Fin.sum_univ_succ] at * <;> decide
theorem inverse_socle : ∀ (q : Fin 7) (i j : Fin 6), 3 ≤ q.val → j.val < 2 → unitInverse q i j = (1 : Matrix (Fin 6) (Fin 6) F2) i j := by
  intro q i j hq hj
  fin_cases q <;> fin_cases i <;> fin_cases j <;> norm_num [op,query,mask,tensor,reverse,unitInverse,N,Matrix.mul_apply,Fin.sum_univ_succ] at * <;> decide

def Active {S : Type*} (q : Fin 7) (w : S → Output) := {s : S // eval q (w s)=1}
noncomputable instance activeFintype {S : Type*} [Fintype S] (q : Fin 7) (w : S → Output) :
    Fintype (Active q w) := by
  classical
  unfold Active
  infer_instance
def columns {S : Type*} (q : Fin 7) (u : S → Input) (w : S → Output) :
    Matrix (Fin 6) (Active q w) F2 := fun i s => u s.val i
def rows {S : Type*} (q : Fin 7) (v : S → Input) (w : S → Output) :
    Matrix (Active q w) (Fin 6) F2 := fun s j => v s.val (reverse j)
theorem active_factorization {S : Type*} [Fintype S] (q : Fin 7)
    (u v : S → Input) (w : S → Output) (h : CoefficientExact u v w) :
    op q = columns q u w * rows q v w := by
  classical
  ext i j
  unfold CoefficientExact at h
  simp only [op,Matrix.mul_apply]
  simp_rw [← h,Finset.mul_sum]
  rw [Finset.sum_comm]
  have he : ∀ s : S, (∑ k : Fin 3, query q k * (u s i * v s (reverse j) * w s k)) =
      if eval q (w s)=1 then u s i * v s (reverse j) else 0 := by
    intro s
    have hh : (∑ k : Fin 3, query q k * (u s i * v s (reverse j) * w s k)) =
        eval q (w s) * u s i * v s (reverse j) := by
      simp only [eval,Finset.sum_mul]
      apply Finset.sum_congr rfl; intro k _; ac_rfl
    rw [hh]
    rcases Contraction.zero_or_one (eval q (w s)) with hz | ho
    · simp [hz]
    · simp [ho]
  simp_rw [he]
  rw [← Finset.sum_filter,← Finset.sum_subtype_eq_sum_filter]
  simp [Matrix.mul_apply,columns,rows,Active]
theorem active_lower {S : Type*} [Fintype S] (q : Fin 7)
    (u v : S → Input) (w : S → Output) (h : CoefficientExact u v w) :
    AlternatingOutputCoupling.sliceBound q ≤ Fintype.card (Active q w) := by
  have hr := (Matrix.rank_mul_le_left (columns q u w) (rows q v w)).trans
    (Matrix.rank_le_card_width (columns q u w))
  rw [← active_factorization q u v w h,op_rank] at hr
  exact hr

#print axioms CoefficientExact
#print axioms op_actual
#print axioms op_rank
#print axioms operators_actual
#print axioms unit_inverse
#print axioms active_factorization
#print axioms active_lower
end
end TanukiT72.OddOutputRankTen
