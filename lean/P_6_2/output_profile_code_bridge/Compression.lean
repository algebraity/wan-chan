import P_6_2.output_profile_code_bridge.Profile

open scoped BigOperators
namespace TanukiP62.OutputProfileCode
open BooleanField
noncomputable section
set_option maxHeartbeats 400000

def evaluation (c r : Coeff) : F2 := ∑ j : Fin 8, r j*c j

def distinctRows (x : OutputProfile.Rows) : Finset Coeff := (Finset.univ.image (rows x)).erase 0
abbrev RowType (x : OutputProfile.Rows) := ↥(distinctRows x)

def compressed (x : OutputProfile.Rows) : Matrix (RowType x) (Fin 8) F2 := fun r j => r.val j

def multiplicity (x : OutputProfile.Rows) (r : Coeff) : Nat :=
  (Finset.univ.filter fun s : Fin 13 => rows x s=r).card

def nonzeroPositions (x : OutputProfile.Rows) : Finset (Fin 13) :=
  Finset.univ.filter fun s => rows x s≠0

theorem mem_distinct (x : OutputProfile.Rows) (r : Coeff) :
    r ∈ distinctRows x ↔ r≠0 ∧ ∃ s : Fin 13, rows x s=r := by
  simp [distinctRows]

theorem row_membership (x : OutputProfile.Rows) (s : Fin 13) (h : rows x s≠0) :
    rows x s ∈ distinctRows x := (mem_distinct x _).mpr ⟨h,s,rfl⟩

theorem multiplicity_positive (x : OutputProfile.Rows) (r : RowType x) : 0 < multiplicity x r.val := by
  obtain ⟨s,hs⟩ := ((mem_distinct x r.val).mp r.property).2
  apply Finset.card_pos.mpr
  exact ⟨s,by simp [hs]⟩

theorem full_evaluation (x : OutputProfile.Rows) (c : Coeff) (s : Fin 13) :
    (matrix x).mulVecLin c s=evaluation c (rows x s) := rfl

theorem compressed_evaluation (x : OutputProfile.Rows) (c : Coeff) (r : RowType x) :
    (compressed x).mulVecLin c r=evaluation c r.val := rfl

theorem evaluation_zero (c : Coeff) : evaluation c 0=0 := by simp [evaluation]

theorem compressed_injective (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) : Function.Injective (compressed x).mulVecLin := by
  apply LinearMap.ker_eq_bot.mp
  apply LinearMap.ker_eq_bot'.mpr
  intro c hc
  apply profile_injective x st hp
  apply funext
  intro s
  change evaluation c (rows x s)=0
  by_cases hz : rows x s=0
  · rw [hz,evaluation_zero]
  · let r : RowType x := ⟨rows x s,row_membership x s hz⟩
    exact congrFun hc r

theorem compressed_rank (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) : (compressed x).rank=8 := by
  rw [Matrix.rank,LinearMap.finrank_range_of_inj (compressed_injective x st hp)]
  simp only [Module.finrank_fintype_fun_eq_card,Fintype.card_fin]

theorem compressed_card_bounds (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) : 8 ≤ Fintype.card (RowType x) ∧ Fintype.card (RowType x) ≤ 13 := by
  constructor
  · rw [← compressed_rank x st hp]
    exact Matrix.rank_le_card_height _
  · simp only [Fintype.card_coe]
    exact (Finset.card_erase_le).trans ((Finset.card_image_le).trans (by simp))

theorem total_multiplicity (x : OutputProfile.Rows) :
    (∑ r : RowType x, multiplicity x r.val)=(nonzeroPositions x).card := by
  calc
    _ = ∑ r ∈ distinctRows x, multiplicity x r :=
      Finset.sum_coe_sort (distinctRows x) (fun r => multiplicity x r)
    _ = (Finset.univ.filter fun s : Fin 13 => rows x s ∈ distinctRows x).card :=
      Finset.sum_card_fiberwise_eq_card_filter Finset.univ (distinctRows x) (rows x)
    _ = (nonzeroPositions x).card := by
      apply congrArg Finset.card
      ext s
      simp only [nonzeroPositions,Finset.mem_filter,Finset.mem_univ,true_and]
      constructor
      · intro h
        exact ((mem_distinct x _).mp h).1
      · exact row_membership x s

theorem total_multiplicity_le (x : OutputProfile.Rows) :
    (∑ r : RowType x, multiplicity x r.val) ≤ 13 := by
  rw [total_multiplicity]
  exact (Finset.card_filter_le _ _).trans (by simp)

def fullWeight (x : OutputProfile.Rows) (c : Coeff) : Nat :=
  (Finset.univ.filter fun s : Fin 13 => evaluation c (rows x s)=1).card

def weighted (x : OutputProfile.Rows) (c : Coeff) : Nat :=
  ∑ r : RowType x, multiplicity x r.val*(if evaluation c r.val=1 then 1 else 0)

/-- Duplicate rows contribute their actual integer multiplicity to support. -/
theorem compression_weight (x : OutputProfile.Rows) (c : Coeff) : weighted x c=fullWeight x c := by
  let active : Finset (Fin 13) := Finset.univ.filter fun s => evaluation c (rows x s)=1
  have hf : ∀ r ∈ distinctRows x,
      (active.filter fun s => rows x s=r).card=multiplicity x r*(if evaluation c r=1 then 1 else 0) := by
    intro r _
    by_cases hr : evaluation c r=1
    · rw [if_pos hr,Nat.mul_one]
      unfold multiplicity
      apply congrArg Finset.card
      ext s
      simp only [Finset.mem_filter,active,Finset.mem_univ,true_and]
      constructor
      · exact And.right
      · intro hs
        exact ⟨hs ▸ hr,hs⟩
    · rw [if_neg hr,Nat.mul_zero]
      apply Finset.card_eq_zero.mpr
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro s hs
      have he := (Finset.mem_filter.mp hs).2
      have ha := (Finset.mem_filter.mp (Finset.mem_filter.mp hs).1).2
      exact hr (he ▸ ha)
  unfold weighted
  rw [Finset.sum_coe_sort (distinctRows x) (fun r => multiplicity x r*(if evaluation c r=1 then 1 else 0))]
  calc
    _ = ∑ r ∈ distinctRows x, (active.filter fun s => rows x s=r).card :=
      Finset.sum_congr rfl (fun r hr => (hf r hr).symm)
    _ = (active.filter fun s => rows x s ∈ distinctRows x).card :=
      Finset.sum_card_fiberwise_eq_card_filter _ _ _
    _ = active.card := by
      apply congrArg Finset.card
      apply Finset.filter_true_of_mem
      intro s hs
      apply row_membership x s
      intro hz
      have ha := (Finset.mem_filter.mp hs).2
      rw [hz,evaluation_zero] at ha
      exact zero_ne_one ha
    _ = fullWeight x c := rfl

#print axioms multiplicity_positive
#print axioms compressed_injective
#print axioms compressed_card_bounds
#print axioms total_multiplicity
#print axioms compression_weight
end
end TanukiP62.OutputProfileCode
