import T_7_2.alternating_output_coupling.Slices
import T_7_2.residual_output_contractions.Union

open scoped BigOperators
namespace TanukiT72.AlternatingOutputCoupling
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def fieldFlag (q : Fin 7) (c : Vec) : Bool :=
  BooleanField.encode (TanukiT72.linearEval (queryVector q) c)
def oddOutput (c : Vec) : Bool :=
  BooleanField.encode (c 1) || BooleanField.encode (c 3) || BooleanField.encode (c 5)
def triggerValue {r : Nat} (u v : Fin r → Residual.SmallVec) (w : Fin r → Vec)
    (q : Fin 7) : Bool := by
  classical
  exact decide (Trigger q u v w)

theorem field_flag_exact (q : Fin 7) (c : Vec) :
    fieldFlag q c = true ↔ TanukiT72.linearEval (queryVector q) c = 1 := by
  simp [fieldFlag, BooleanField.encode]

theorem trigger_value_exact {r : Nat} (u v : Fin r → Residual.SmallVec) (w : Fin r → Vec)
    (q : Fin 7) : triggerValue u v w q = true ↔ Trigger q u v w := by
  simp [triggerValue]

theorem odd_pointwise_count : ∀ c : Vec,
    (∑ q : Fin 7, if fieldFlag q c = true then 1 else 0) =
      4 * (if oddOutput c = true then 1 else 0) := by decide +kernel

theorem field_flag_implies_odd : ∀ q : Fin 7, ∀ c : Vec,
    fieldFlag q c = true → oddOutput c = true := by decide +kernel

theorem odd_has_query : ∀ c : Vec, oddOutput c = true ↔ ∃ q : Fin 7, fieldFlag q c = true :=
  by decide +kernel

theorem rank_sum : (∑ q : Fin 7, sliceBound q) = 34 := by decide

theorem active_card_flags {r : Nat} (q : Fin 7) (w : Fin r → Vec) :
    Fintype.card (Active q w) = (SubsetCardinality.trueSet (fun s => fieldFlag q (w s))).card := by
  classical
  rw [← SubsetCardinality.true_card_subtype]
  exact Fintype.card_congr
    { toFun := fun s => ⟨s.val, (field_flag_exact q (w s.val)).mpr s.property⟩
      invFun := fun s => ⟨s.val, (field_flag_exact q (w s.val)).mp s.property⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }

theorem output_count_sum {r : Nat} (w : Fin r → Vec) :
    (∑ q : Fin 7, (SubsetCardinality.trueSet (fun s => fieldFlag q (w s))).card) =
      4 * (SubsetCardinality.trueSet (fun s => oddOutput (w s))).card := by
  simp_rw [ResidualOutputUnion.true_card_sum]
  rw [Finset.sum_comm]
  simp_rw [odd_pointwise_count]
  rw [Finset.mul_sum]

theorem summed_coupling {r : Nat} (u v : Fin r → Residual.SmallVec) (w : Fin r → Vec)
    (h : Residual.coefficientExact u v w) :
    34 + (SubsetCardinality.trueSet (triggerValue u v w)).card ≤
      4 * (SubsetCardinality.trueSet (fun s => oddOutput (w s))).card := by
  classical
  have hs := Finset.sum_le_sum
    (fun q (_ : q ∈ (Finset.univ : Finset (Fin 7))) => coupled_active_support q u v w h)
  simp_rw [active_card_flags] at hs
  rw [output_count_sum, Finset.sum_add_distrib, rank_sum] at hs
  simpa only [ResidualOutputUnion.true_card_sum, trigger_value_exact] using hs

theorem any_trigger_at_least_four {r : Nat} (u v : Fin r → Residual.SmallVec) (w : Fin r → Vec)
    (hg : ∃ q : Fin 7, Trigger q u v w) :
    4 ≤ (SubsetCardinality.trueSet (triggerValue u v w)).card := by
  classical
  obtain ⟨q0,s,heq,hact⟩ := hg
  have hf := (field_flag_exact q0 (w s)).mpr hact
  have ho := field_flag_implies_odd q0 (w s) hf
  have hsub : SubsetCardinality.trueSet (fun q => fieldFlag q (w s)) ⊆
      SubsetCardinality.trueSet (triggerValue u v w) := by
    intro q hq
    have hqf := (Finset.mem_filter.mp hq).2
    apply Finset.mem_filter.mpr
    exact ⟨Finset.mem_univ q, (trigger_value_exact u v w q).mpr
      ⟨s,heq,(field_flag_exact q (w s)).mp hqf⟩⟩
  have hc := Finset.card_le_card hsub
  rw [ResidualOutputUnion.true_card_sum, odd_pointwise_count, ho] at hc
  simpa using hc

theorem all_trigger_count {r : Nat} (u v : Fin r → Residual.SmallVec) (w : Fin r → Vec)
    (hg : ∀ q : Fin 7, Trigger q u v w) :
    (SubsetCardinality.trueSet (triggerValue u v w)).card = 7 := by
  classical
  have ht : SubsetCardinality.trueSet (triggerValue u v w) = Finset.univ := by
    ext q
    simp [SubsetCardinality.trueSet, trigger_value_exact, hg q]
  rw [ht]
  simp

theorem any_trigger_iff_equal_odd {r : Nat} (u v : Fin r → Residual.SmallVec) (w : Fin r → Vec) :
    (∃ q : Fin 7, Trigger q u v w) ↔ ∃ s : Fin r, u s = v s ∧ oddOutput (w s) = true := by
  constructor
  · rintro ⟨q,s,heq,hact⟩
    exact ⟨s,heq,field_flag_implies_odd q (w s) ((field_flag_exact q (w s)).mpr hact)⟩
  · rintro ⟨s,heq,ho⟩
    obtain ⟨q,hq⟩ := (odd_has_query (w s)).mp ho
    exact ⟨q,s,heq,(field_flag_exact q (w s)).mp hq⟩

theorem odd_union_bounds {r : Nat} (u v : Fin r → Residual.SmallVec) (w : Fin r → Vec)
    (h : Residual.coefficientExact u v w) :
    9 ≤ (SubsetCardinality.trueSet (fun s => oddOutput (w s))).card ∧
    ((∃ q : Fin 7, Trigger q u v w) →
      10 ≤ (SubsetCardinality.trueSet (fun s => oddOutput (w s))).card) ∧
    ((∀ q : Fin 7, Trigger q u v w) →
      11 ≤ (SubsetCardinality.trueSet (fun s => oddOutput (w s))).card) := by
  have hs := summed_coupling u v w h
  refine ⟨by omega, ?_, ?_⟩
  · intro hg
    have ht := any_trigger_at_least_four u v w hg
    omega
  · intro hg
    rw [all_trigger_count u v w hg] at hs
    omega

#print axioms odd_pointwise_count
#print axioms field_flag_implies_odd
#print axioms rank_sum
#print axioms summed_coupling
#print axioms any_trigger_at_least_four
#print axioms any_trigger_iff_equal_odd
#print axioms odd_union_bounds
end
end TanukiT72.AlternatingOutputCoupling
