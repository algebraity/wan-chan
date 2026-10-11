import P_6_3.encoding_semantics.Polynomial
import Mathlib.Data.List.Sort
import Mathlib.Data.List.OfFn
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Group.List.Basic

open scoped BigOperators
namespace TanukiP63.FourEvaluationSorting
noncomputable section
set_option maxHeartbeats 0

abbrev Term := VecIn × VecIn × VecOut

def keyLE (key : VecIn → Nat) (a b : Term) : Bool := decide (key a.1 ≤ key b.1)

theorem sorted_pairwise (key : VecIn → Nat) (ts : List Term) :
    (ts.mergeSort (keyLE key)).Pairwise (fun a b => key a.1 ≤ key b.1) := by
  have ht : ∀ a b c : Term, keyLE key a b → keyLE key b c → keyLE key a c := by
    intro a b c hab hbc
    simp only [keyLE, decide_eq_true_eq] at *
    exact Nat.le_trans hab hbc
  have hh : ∀ a b : Term, keyLE key a b || keyLE key b a := by
    intro a b
    simp only [keyLE, Bool.or_eq_true, decide_eq_true_eq]
    exact Nat.le_total _ _
  simpa only [keyLE, decide_eq_true_eq] using List.pairwise_mergeSort ht hh ts

/-- Sort ten complete unselected triples, fix the four selected triples, and
preserve every common predicate on unselected triples. -/
theorem sort_remaining_preserving (key : VecIn → Nat)
    (p : VecIn → VecIn → VecOut → Prop)
    (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut)
    (h : coefficientExact u v w)
    (hp : ∀ i : Fin 10, p (u i.succ.succ.succ.succ)
      (v i.succ.succ.succ.succ) (w i.succ.succ.succ.succ)) :
    ∃ u' v' : Fin 14 → VecIn, ∃ w' : Fin 14 → VecOut,
      coefficientExact u' v' w' ∧
      (∀ s : Fin 4, u' (s.castAdd 10)=u (s.castAdd 10) ∧
        v' (s.castAdd 10)=v (s.castAdd 10) ∧ w' (s.castAdd 10)=w (s.castAdd 10)) ∧
      (∀ i j : Fin 10, i.val<j.val →
        key (u' i.succ.succ.succ.succ)≤key (u' j.succ.succ.succ.succ)) ∧
      (∀ i : Fin 10, p (u' i.succ.succ.succ.succ)
        (v' i.succ.succ.succ.succ) (w' i.succ.succ.succ.succ)) := by
  let rows : Fin 10 → Term := fun i =>
    (u i.succ.succ.succ.succ,v i.succ.succ.succ.succ,w i.succ.succ.succ.succ)
  let sl := (List.ofFn rows).mergeSort (keyLE key)
  have hperm : sl.Perm (List.ofFn rows) := List.mergeSort_perm _ _
  have hl : sl.length = 10 := by simpa using hperm.length_eq
  let sf : Fin 10 → Term := fun i => sl[i.val]'(by rw [hl];exact i.isLt)
  have hsf : List.ofFn sf = sl := by
    apply List.ext_getElem?
    intro i
    simp only [List.getElem?_ofFn]
    by_cases hi : i < 10
    · simp only [hi, dite_eq_left]
      rw [List.getElem?_eq_getElem (by rw [hl];exact hi)]
    · rw [dite_eq_right hi]
      exact (List.getElem?_eq_none (by rw [hl];omega)).symm
  let u' : Fin 14 → VecIn := Fin.cases (u 0) (Fin.cases (u 1)
    (Fin.cases (u 2) (Fin.cases (u 3) (fun i => (sf i).1))))
  let v' : Fin 14 → VecIn := Fin.cases (v 0) (Fin.cases (v 1)
    (Fin.cases (v 2) (Fin.cases (v 3) (fun i => (sf i).2.1))))
  let w' : Fin 14 → VecOut := Fin.cases (w 0) (Fin.cases (w 1)
    (Fin.cases (w 2) (Fin.cases (w 3) (fun i => (sf i).2.2))))
  refine ⟨u',v',w',?_,?_,?_,?_⟩
  · intro i j k
    let f : Term → F3 := fun t => t.1 i*t.2.1 j*t.2.2 k
    have hs : (List.ofFn (fun a : Fin 10 => f (sf a))).sum =
        (List.ofFn (fun a : Fin 10 => f (rows a))).sum := by
      change (List.ofFn (f ∘ sf)).sum = (List.ofFn (f ∘ rows)).sum
      rw [← List.map_ofFn, ← List.map_ofFn, hsf]
      exact (hperm.map f).sum_eq
    have hs' : (∑ a : Fin 10, f (sf a))=∑ a : Fin 10, f (rows a) := by
      simpa only [Fin.sum_ofFn] using hs
    rw [Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_succ]
    change u 0 i*v 0 j*w 0 k + (u 1 i*v 1 j*w 1 k +
      (u 2 i*v 2 j*w 2 k + (u 3 i*v 3 j*w 3 k +
        (∑ a : Fin 10,f (sf a)))))=tensor i j k
    rw [hs']
    have hh := h i j k
    rw [Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_succ] at hh
    exact hh
  · intro s
    fin_cases s <;> exact ⟨rfl,rfl,rfl⟩
  · intro i j hij
    have hs := sorted_pairwise key (List.ofFn rows)
    exact List.pairwise_iff_getElem.mp hs i.val j.val
      (by change i.val<sl.length;rw [hl];exact i.isLt)
      (by change j.val<sl.length;rw [hl];exact j.isLt) hij
  · intro i
    change p (sf i).1 (sf i).2.1 (sf i).2.2
    have hm : sf i∈sl := List.getElem_mem _
    have hm' : sf i∈List.ofFn rows := hperm.mem_iff.mp hm
    obtain ⟨j,hj⟩ := List.mem_ofFn.mp hm'
    rw [← hj]
    exact hp j

#print axioms sort_remaining_preserving
end
end TanukiP63.FourEvaluationSorting
