import T_6_2.unit_first_form_normalization.Unit
import T_6_2.unit_first_form_normalization.TailSorting
import C_6_2.summand_sorting.Comparator

namespace TanukiT62.NormalizedPacket
open UnitFirstForm
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def fixedFirst (m : Fin 64) : Bool :=
  !(m.val.testBit 0) && !(m.val.testBit 1) && !(m.val.testBit 2) &&
  !(m.val.testBit 3) && !(m.val.testBit 4) && m.val.testBit 5

def nonzeroClause (m : Fin 64) : Bool :=
  (List.ofFn (fun i : Fin 6 => m.val.testBit i.val)).foldl Bool.or false

theorem fixedFirst_exact : ∀ m : Fin 64, fixedFirst m = true ↔ m = 32 := by decide

theorem beta_bit_exact : ∀ m : Fin 64, mask m 0 = 1 ↔ m.val.testBit 0 = true := by decide

theorem nonzeroClause_exact : ∀ m : Fin 64,
    nonzeroClause m = true ↔ mask m ≠ 0 := by decide

theorem normalized_sorted_vectors (u v w : Fin 13 → Vec) (h : coefficientExact u v w) :
    ∃ u' v' w' : Fin 13 → Vec, coefficientExact u' v' w' ∧
      u' 0 = mask 32 ∧ v' 0 0 = 1 ∧ w' 0 ≠ 0 ∧
      (∀ i j : Fin 12, i.val < j.val →
        (chooseMask (u' i.succ)).val ≤ (chooseMask (u' j.succ)).val) := by
  obtain ⟨un,vn,wn,he,hu,hv,hw⟩ := normalize_thirteen u v w h
  obtain ⟨u',v',w',hs,hu0,hv0,hw0,ho⟩ :=
    TailSorting.sort_tail (fun a => (chooseMask a).val) un vn wn he
  refine ⟨u',v',w',hs,hu0.trans hu,?_,?_,ho⟩
  · rw [hv0]
    exact hv
  · rw [hw0]
    exact hw

theorem normalized_sorted_masks (u v w : Fin 13 → Vec) (h : coefficientExact u v w) :
    ∃ a b c : Fin 13 → Fin 64,
      coefficientExact (fun s => mask (a s)) (fun s => mask (b s)) (fun s => mask (c s)) ∧
      fixedFirst (a 0) = true ∧ (b 0).val.testBit 0 = true ∧ nonzeroClause (c 0) = true ∧
      (∀ i j : Fin 12, i.val < j.val → (a i.succ).val ≤ (a j.succ).val) := by
  obtain ⟨u',v',w',he,hu,hv,hw,ho⟩ := normalized_sorted_vectors u v w h
  let a : Fin 13 → Fin 64 := fun s => chooseMask (u' s)
  let b : Fin 13 → Fin 64 := fun s => chooseMask (v' s)
  let c : Fin 13 → Fin 64 := fun s => chooseMask (w' s)
  refine ⟨a,b,c,?_,?_,?_,?_,ho⟩
  · dsimp only [a,b,c]
    simpa only [chooseMask_correct] using he
  · apply (fixedFirst_exact _).mpr
    change chooseMask (u' 0) = 32
    rw [hu, chooseMask_mask]
  · apply (beta_bit_exact _).mp
    change mask (chooseMask (v' 0)) 0 = 1
    rw [chooseMask_correct]
    exact hv
  · apply (nonzeroClause_exact _).mpr
    change mask (chooseMask (w' 0)) ≠ 0
    rw [chooseMask_correct]
    exact hw

/-- Exact existential extension for the eight selected clauses and eleven
generic nine-auxiliary comparators. No comparator touches the selected term. -/
theorem packet_preserves_solution (u v w : Fin 13 → Vec) (h : coefficientExact u v w) :
    ∃ (a b c : Fin 13 → Fin 64) (z : Fin 11 → TanukiC62.Comparator.Aux),
      coefficientExact (fun s => mask (a s)) (fun s => mask (b s)) (fun s => mask (c s)) ∧
      fixedFirst (a 0) = true ∧ (b 0).val.testBit 0 = true ∧ nonzeroClause (c 0) = true ∧
      (∀ i : Fin 11, TanukiC62.Comparator.constraints
        (a i.castSucc.succ) (a i.succ.succ) (z i)) := by
  obtain ⟨a,b,c,he,hf,hb,hc,ho⟩ := normalized_sorted_masks u v w h
  have ha : ∀ i : Fin 11, ∃ z : TanukiC62.Comparator.Aux,
      TanukiC62.Comparator.constraints (a i.castSucc.succ) (a i.succ.succ) z := by
    intro i
    apply (TanukiC62.Comparator.comparator_exact _ _).mpr
    apply ho i.castSucc i.succ
    simp
  choose z hz using ha
  exact ⟨a,b,c,z,he,hf,hb,hc,hz⟩

#print axioms fixedFirst_exact
#print axioms nonzeroClause_exact
#print axioms normalized_sorted_vectors
#print axioms normalized_sorted_masks
#print axioms packet_preserves_solution
end
end TanukiT62.NormalizedPacket
