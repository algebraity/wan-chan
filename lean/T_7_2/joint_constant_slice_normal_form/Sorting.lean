import T_7_2.residual_constant_slice_extraction.Global

open scoped BigOperators
namespace TanukiT72.JointConstantSliceNormalForm
noncomputable section
set_option maxHeartbeats 0
open TailSorting

/-- Sort the fourteen whole triples after the two socle terms and the selected
    constant-slice term, fixing all three distinguished slots exactly. -/
theorem sort_fourteen_preserving (key : Vec → Nat) (p : Vec → Vec → Vec → Prop)
    (u v w : Fin 17 → Vec) (h : coefficientExact u v w)
    (htail : ∀ i : Fin 14, p (u i.succ.succ.succ) (v i.succ.succ.succ)
      (w i.succ.succ.succ)) :
    ∃ u' v' w' : Fin 17 → Vec,
      coefficientExact u' v' w' ∧
      (∀ s : Fin 3, u' (s.castAdd 14)=u (s.castAdd 14) ∧
        v' (s.castAdd 14)=v (s.castAdd 14) ∧ w' (s.castAdd 14)=w (s.castAdd 14)) ∧
      (∀ i j : Fin 14, i.val<j.val → key (u' i.succ.succ.succ)≤key (u' j.succ.succ.succ)) ∧
      ∀ i : Fin 14, p (u' i.succ.succ.succ) (v' i.succ.succ.succ) (w' i.succ.succ.succ) := by
  let rows : Fin 14 → Term := fun i => (u i.succ.succ.succ,v i.succ.succ.succ,w i.succ.succ.succ)
  let sl := (List.ofFn rows).mergeSort (maskLE key)
  have hp : sl.Perm (List.ofFn rows) := List.mergeSort_perm _ _
  have hl : sl.length=14 := by simpa using hp.length_eq
  let sf : Fin 14 → Term := fun i => sl[i.val]'(by rw [hl];exact i.isLt)
  have hsf : List.ofFn sf=sl := by
    apply List.ext_getElem?
    intro i
    simp only [List.getElem?_ofFn]
    by_cases hi : i<14
    · simp only [hi,dif_pos]
      rw [List.getElem?_eq_getElem (by rw [hl];exact hi)]
    · rw [dif_neg hi]
      exact (List.getElem?_eq_none (by rw [hl];omega)).symm
  let u' : Fin 17 → Vec := Fin.cons (u 0) (Fin.cons (u 1) (Fin.cons (u 2) (fun i => (sf i).1)))
  let v' : Fin 17 → Vec := Fin.cons (v 0) (Fin.cons (v 1) (Fin.cons (v 2) (fun i => (sf i).2.1)))
  let w' : Fin 17 → Vec := Fin.cons (w 0) (Fin.cons (w 1) (Fin.cons (w 2) (fun i => (sf i).2.2)))
  refine ⟨u',v',w',?_,?_,?_,?_⟩
  · intro i j k
    let f : Term → F2 := fun t => t.1 i*t.2.1 j*t.2.2 k
    have hs : (List.ofFn (fun a : Fin 14 => f (sf a))).sum=
        (List.ofFn (fun a : Fin 14 => f (rows a))).sum := by
      change (List.ofFn (f ∘ sf)).sum=(List.ofFn (f ∘ rows)).sum
      rw [← List.map_ofFn,← List.map_ofFn,hsf]
      exact (hp.map f).sum_eq
    have hs' : (∑ a : Fin 14, f (sf a))=∑ a : Fin 14, f (rows a) := by
      simpa only [Fin.sum_ofFn] using hs
    rw [Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_succ]
    change u 0 i*v 0 j*w 0 k+(u 1 i*v 1 j*w 1 k+
      (u 2 i*v 2 j*w 2 k+(∑ a : Fin 14, f (sf a))))=tensor i j k
    rw [hs']
    have he := h i j k
    rw [Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_succ] at he
    exact he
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
    have hm' : sf i∈List.ofFn rows := hp.mem_iff.mp hm
    obtain ⟨j,hj⟩ := List.mem_ofFn.mp hm'
    rw [← hj]
    exact htail j

#print axioms sort_fourteen_preserving
end
end TanukiT72.JointConstantSliceNormalForm
