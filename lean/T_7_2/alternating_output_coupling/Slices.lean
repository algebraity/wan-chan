import T_7_2.alternating_output_coupling.RankTight

open scoped BigOperators Matrix
namespace TanukiT72.AlternatingOutputCoupling
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def queryMask : Fin 7 → Nat := ![2,8,10,32,34,40,42]
def queryIndex : Fin 7 → Fin 127 := ![1,7,9,31,33,39,41]
def sliceBound : Fin 7 → Nat := ![2,4,4,6,6,6,6]
def queryVector (q : Fin 7) : Vec := ResidualContraction.outputMask (queryMask q)
def slice (q : Fin 7) : Matrix (Fin 6) (Fin 6) F2 :=
  ResidualContraction.outputMatrix (queryVector q)

theorem query_index_actual : ∀ q : Fin 7, (queryIndex q).val + 1 = queryMask q := by decide
theorem slice_bound_le_six : ∀ q : Fin 7, sliceBound q ≤ 6 := by decide
theorem selected_threshold : ∀ q : Fin 7,
    (ResidualContraction.outputWitness (queryIndex q)).threshold = sliceBound q := by decide

theorem actual_slice_lower (q : Fin 7) : sliceBound q ≤ (slice q).rank := by
  rw [← selected_threshold q]
  have hm := ResidualContraction.output_minor_inverse (queryIndex q)
  rw [query_index_actual] at hm
  exact ResidualContraction.minor_rank_lower _ _ _ _ hm

def thinColumns (q : Fin 7) : Matrix (Fin 6) (Fin (sliceBound q)) F2 :=
  fun i j => slice q i ⟨j.val, Nat.lt_of_lt_of_le j.isLt (slice_bound_le_six q)⟩
def rowSelector (q : Fin 7) : Matrix (Fin (sliceBound q)) (Fin 6) F2 :=
  fun j k => if j.val = k.val then 1 else 0

theorem actual_slice_factor : ∀ q : Fin 7, thinColumns q * rowSelector q = slice q := by
  intro q
  fin_cases q <;> decide +kernel

theorem actual_slice_rank (q : Fin 7) : (slice q).rank = sliceBound q := by
  have hl := actual_slice_lower q
  have hh := (Matrix.rank_mul_le_left (thinColumns q) (rowSelector q)).trans
    (Matrix.rank_le_card_width (thinColumns q))
  rw [actual_slice_factor q] at hh
  simp only [Fintype.card_fin] at hh
  omega

theorem actual_slice_alternating : ∀ q : Fin 7, ∀ a : Residual.SmallVec,
    a ⬝ᵥ (slice q *ᵥ a) = 0 := by
  intro q
  fin_cases q <;> decide +kernel

def Active {r : Nat} (q : Fin 7) (w : Fin r → Vec) :=
  {s : Fin r // TanukiT72.linearEval (queryVector q) (w s) = 1}
noncomputable instance activeFintype {r : Nat} (q : Fin 7) (w : Fin r → Vec) :
    Fintype (Active q w) := by
  classical
  unfold Active
  infer_instance

def activeFirst {r : Nat} (q : Fin 7) (u : Fin r → Residual.SmallVec)
    (w : Fin r → Vec) : Matrix (Fin 6) (Active q w) F2 := fun i s => u s.val i
def activeSecond {r : Nat} (q : Fin 7) (v : Fin r → Residual.SmallVec)
    (w : Fin r → Vec) : Matrix (Active q w) (Fin 6) F2 := fun s j => v s.val j

theorem active_factorization {r : Nat} (q : Fin 7)
    (u v : Fin r → Residual.SmallVec) (w : Fin r → Vec)
    (h : Residual.coefficientExact u v w) :
    slice q = activeFirst q u w * activeSecond q v w := by
  classical
  ext i j
  change ResidualContraction.outputMatrix (queryVector q) i j =
    (activeFirst q u w * activeSecond q v w) i j
  rw [ResidualContraction.output_entries u v w h, Matrix.mul_apply]
  have he : ∀ s : Fin r, TanukiT72.linearEval (queryVector q) (w s) * u s i * v s j =
      if TanukiT72.linearEval (queryVector q) (w s) = 1 then u s i * v s j else 0 := by
    intro s
    rcases Contraction.zero_or_one (TanukiT72.linearEval (queryVector q) (w s)) with hz | ho
    · simp [hz]
    · simp [ho]
  simp_rw [he]
  rw [← Finset.sum_filter, ← Finset.sum_subtype_eq_sum_filter]
  simp [activeFirst, activeSecond, Active]

def Trigger {r : Nat} (q : Fin 7) (u v : Fin r → Residual.SmallVec) (w : Fin r → Vec) : Prop :=
  ∃ s : Fin r, u s = v s ∧ TanukiT72.linearEval (queryVector q) (w s) = 1

noncomputable instance triggerDecidable {r : Nat} (q : Fin 7)
    (u v : Fin r → Residual.SmallVec) (w : Fin r → Vec) : Decidable (Trigger q u v w) :=
  Classical.propDecidable _

theorem coupled_active_support {r : Nat} (q : Fin 7)
    (u v : Fin r → Residual.SmallVec) (w : Fin r → Vec)
    (h : Residual.coefficientExact u v w) :
    sliceBound q + (if Trigger q u v w then 1 else 0) ≤ Fintype.card (Active q w) := by
  classical
  have hf := active_factorization q u v w h
  split_ifs with hg
  · have hs : (activeFirst q u w * activeSecond q v w).rank < Fintype.card (Active q w) := by
      apply alternating_equal_factor_strict
      · intro a
        rw [← hf]
        exact actual_slice_alternating q a
      · obtain ⟨s,heq,hact⟩ := hg
        exact ⟨⟨s,hact⟩, fun i => congrFun heq i⟩
    rw [← hf, actual_slice_rank q] at hs
    omega
  · have hr := (Matrix.rank_mul_le_left (activeFirst q u w) (activeSecond q v w)).trans
      (Matrix.rank_le_card_width (activeFirst q u w))
    rw [← hf, actual_slice_rank q] at hr
    omega

#print axioms query_index_actual
#print axioms selected_threshold
#print axioms actual_slice_factor
#print axioms actual_slice_rank
#print axioms actual_slice_alternating
#print axioms active_factorization
#print axioms coupled_active_support
end
end TanukiT72.AlternatingOutputCoupling
