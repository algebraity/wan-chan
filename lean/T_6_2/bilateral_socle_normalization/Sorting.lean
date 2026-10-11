import T_6_2.unit_first_form_normalization.Unit
import T_6_2.unit_first_form_normalization.TailSorting
import Mathlib.Data.List.Sort
import Mathlib.Data.List.OfFn
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic

open scoped BigOperators
namespace TanukiT62.BilateralSocleSorting
noncomputable section
set_option maxHeartbeats 0

open TailSorting UnitFirstForm

/-- Sorting eleven whole triples preserves indices zero and one exactly and every coefficient.
The key is arbitrary, later instantiated by unsigned chooseMask. -/
theorem sort_remaining_preserving (key : Vec → Nat) (p : Vec → Vec → Vec → Prop)
    (u v w : Fin 13 → Vec) (h : coefficientExact u v w)
    (htail : ∀ i : Fin 11, p (u i.succ.succ) (v i.succ.succ) (w i.succ.succ)) :
    ∃ u' v' w' : Fin 13 → Vec,
      coefficientExact u' v' w' ∧ u' 0 = u 0 ∧ v' 0 = v 0 ∧ w' 0 = w 0 ∧
      u' 1 = u 1 ∧ v' 1 = v 1 ∧ w' 1 = w 1 ∧
      (∀ i j : Fin 11, i.val < j.val → key (u' i.succ.succ) ≤ key (u' j.succ.succ)) ∧
      (∀ i : Fin 11, p (u' i.succ.succ) (v' i.succ.succ) (w' i.succ.succ)) := by
  let rows : Fin 11 → Term := fun i => (u i.succ.succ,v i.succ.succ,w i.succ.succ)
  let sl := (List.ofFn rows).mergeSort (maskLE key)
  have hp : sl.Perm (List.ofFn rows) := List.mergeSort_perm _ _
  have hl : sl.length = 11 := by simpa using hp.length_eq
  let sf : Fin 11 → Term := fun i => sl[i.val]'(by rw [hl];exact i.isLt)
  have hsf : List.ofFn sf = sl := by
    apply List.ext_getElem?
    intro i
    simp only [List.getElem?_ofFn]
    by_cases hi : i < 11
    · simp only [hi, dif_pos]
      rw [List.getElem?_eq_getElem (by rw [hl];exact hi)]
    · rw [dif_neg hi]
      exact (List.getElem?_eq_none (by rw [hl];omega)).symm
  let u' : Fin 13 → Vec := Fin.cases (u 0) (Fin.cases (u 1) (fun i => (sf i).1))
  let v' : Fin 13 → Vec := Fin.cases (v 0) (Fin.cases (v 1) (fun i => (sf i).2.1))
  let w' : Fin 13 → Vec := Fin.cases (w 0) (Fin.cases (w 1) (fun i => (sf i).2.2))
  refine ⟨u',v',w',?_,rfl,rfl,rfl,rfl,rfl,rfl,?_,?_⟩
  · intro i j k
    let f : Term → F2 := fun t => t.1 i * t.2.1 j * t.2.2 k
    have hs : (List.ofFn (fun a : Fin 11 => f (sf a))).sum =
        (List.ofFn (fun a : Fin 11 => f (rows a))).sum := by
      change (List.ofFn (f ∘ sf)).sum = (List.ofFn (f ∘ rows)).sum
      rw [← List.map_ofFn, ← List.map_ofFn, hsf]
      exact (hp.map f).sum_eq
    have hs' : (∑ a : Fin 11, f (sf a)) = ∑ a : Fin 11, f (rows a) := by
      simpa only [Fin.sum_ofFn] using hs
    rw [Fin.sum_univ_succ, Fin.sum_univ_succ]
    change u 0 i * v 0 j * w 0 k + (u 1 i * v 1 j * w 1 k + (∑ a : Fin 11, f (sf a))) = tensor i j k
    rw [hs']
    have hh := h i j k
    rw [Fin.sum_univ_succ, Fin.sum_univ_succ] at hh
    exact hh
  · intro i j hij
    have hs := sorted_pairwise key (List.ofFn rows)
    have ho := List.pairwise_iff_getElem.mp hs i.val j.val
      (by change i.val < sl.length;rw [hl];exact i.isLt)
      (by change j.val < sl.length;rw [hl];exact j.isLt) hij
    exact ho

  · intro i
    change p (sf i).1 (sf i).2.1 (sf i).2.2
    have hm : sf i ∈ sl := List.getElem_mem _
    have hm' : sf i ∈ List.ofFn rows := hp.mem_iff.mp hm
    obtain ⟨j,hj⟩ := List.mem_ofFn.mp hm'
    rw [← hj]
    exact htail j


/-- Moving a distinguished nonzero-index term to index one fixes zero and preserves
all predicates on the nonzero-index terms. This is a whole-triple permutation. -/
theorem move_to_one (p : Vec → Vec → Vec → Prop)
    (u v w : Fin 13 → Vec) (h : coefficientExact u v w)
    (s : Fin 13) (hs : s ≠ 0)
    (htail : ∀ i : Fin 13, i ≠ 0 → p (u i) (v i) (w i)) :
    ∃ u' v' w' : Fin 13 → Vec,
      coefficientExact u' v' w' ∧
      u' 0 = u 0 ∧ v' 0 = v 0 ∧ w' 0 = w 0 ∧
      u' 1 = u s ∧ v' 1 = v s ∧ w' 1 = w s ∧
      (∀ i : Fin 13, i ≠ 0 → p (u' i) (v' i) (w' i)) := by
  let e : Equiv.Perm (Fin 13) := Equiv.swap 1 s
  have he0 : e 0 = 0 := Equiv.swap_apply_of_ne_of_ne (by decide) hs.symm
  have he1 : e 1 = s := Equiv.swap_apply_left 1 s
  refine ⟨u ∘ e,v ∘ e,w ∘ e,exact_reindexed u v w h e,?_,?_,?_,?_,?_,?_,?_⟩
  · simp only [Function.comp_apply,he0]
  · simp only [Function.comp_apply,he0]
  · simp only [Function.comp_apply,he0]
  · simp only [Function.comp_apply,he1]
  · simp only [Function.comp_apply,he1]
  · simp only [Function.comp_apply,he1]
  · intro i hi
    apply htail (e i)
    intro hz
    exact hi (e.injective (hz.trans he0.symm))

#print axioms move_to_one

#print axioms sort_remaining_preserving
end
end TanukiT62.BilateralSocleSorting
