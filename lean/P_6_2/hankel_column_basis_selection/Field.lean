import P_6_2.hankel_rank_five_tail_factorization.Factorization
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.Data.List.Sort
import Mathlib.Data.List.FinRange

open scoped BigOperators
namespace TanukiP62.HankelColumnBasis
noncomputable section
set_option maxHeartbeats 400000

/-- Factor through five actual columns. Padding repeats a selected column
when rank is positive, and uses actual index zero at rank zero. -/
theorem actual_column_factorization (M : Matrix (Fin 25) (Fin 13) F2) (hr : M.rank ≤ 5) :
    ∃ indices : Fin 5 → Fin 13, ∃ B : Matrix (Fin 25) (Fin 5) F2,
      ∃ Z : Matrix (Fin 5) (Fin 13) F2, M=B*Z ∧ ∀ r d, B r d=M r (indices d) := by
  obtain ⟨κ,a,ha,hsp,hli⟩ := exists_linearIndependent' F2 M.col
  haveI : Finite κ := Finite.of_injective a ha
  letI : Fintype κ := Fintype.ofFinite κ
  let t := Fintype.card κ
  let b := Module.Basis.span hli
  have ht : t ≤ 5 := by
    have hcard : t=M.rank := by
      rw [Matrix.rank_eq_finrank_span_cols,← hsp]
      exact (Module.finrank_eq_card_basis b).symm
    rw [hcard]
    exact hr
  let e : Fin t ≃ κ := (Fintype.equivFin κ).symm
  let bf := b.reindex e.symm
  let select : Fin t → Fin 13 := fun d => a (e d)
  let default : Fin 13 := if h : t=0 then 0 else select ⟨0,by omega⟩
  let index0 : Fin (t+(5-t)) → Fin 13 := Fin.addCases select (fun _ => default)
  let B0 : Matrix (Fin 25) (Fin (t+(5-t))) F2 := fun r d => M r (index0 d)
  let Z0 : Matrix (Fin (t+(5-t))) (Fin 13) F2 := fun d s =>
    Fin.addCases (fun q => bf.repr ⟨M.col s,by rw [hsp];exact Submodule.subset_span ⟨s,rfl⟩⟩ q)
      (fun _ => 0) d
  let col : Fin 13 → Submodule.span F2 (Set.range (M.col ∘ a)) := fun s =>
    ⟨M.col s,by rw [hsp];exact Submodule.subset_span ⟨s,rfl⟩⟩
  have hb : ∀ d : Fin t, (bf d).val=M.col (select d) := by
    intro d
    simp only [bf,Module.Basis.reindex_apply,b,Module.Basis.coe_span_apply,select,Function.comp_apply,Equiv.symm_symm]
  have hm : B0*Z0=M := by
    ext r s
    rw [Matrix.mul_apply]
    simp only [B0,Z0,index0]
    rw [Fin.sum_univ_add (a := t) (b := 5-t)]
    simp only [Fin.addCases_left,Fin.addCases_right,mul_zero,Finset.sum_const_zero,add_zero]
    have hh := congrArg (fun v : Submodule.span F2 (Set.range (M.col ∘ a)) => v.val r)
      (bf.sum_repr (col s))
    have hh' : (∑ d : Fin t, bf.repr (col s) d * M r (select d))=M r s := by
      simpa only [Submodule.coe_sum,Submodule.coe_smul,Finset.sum_apply,Pi.smul_apply,
        smul_eq_mul,hb,col,Matrix.col_apply] using hh
    rw [← hh']
    apply Finset.sum_congr rfl
    intro d _
    exact mul_comm _ _
  have hdim : t+(5-t)=5 := Nat.add_sub_of_le ht
  let f : Fin 5 ≃ Fin (t+(5-t)) := finCongr hdim.symm
  refine ⟨fun d => index0 (f d),B0.submatrix id f,Z0.submatrix f id,?_,?_⟩
  · rw [Matrix.submatrix_mul_equiv,hm,Matrix.submatrix_id_id]
  · intro r d
    rfl

def keyLE (indices : Fin 5 → Fin 13) (a b : Fin 5) : Bool := decide (indices a ≤ indices b)

theorem sorted_pairwise (indices : Fin 5 → Fin 13) (ts : List (Fin 5)) :
    (ts.mergeSort (keyLE indices)).Pairwise (fun a b => indices a ≤ indices b) := by
  have ht : ∀ a b c : Fin 5, keyLE indices a b → keyLE indices b c → keyLE indices a c := by
    intro a b c hab hbc
    simp only [keyLE,decide_eq_true_eq] at *
    exact le_trans hab hbc
  have hh : ∀ a b : Fin 5, keyLE indices a b || keyLE indices b a := by
    intro a b
    simp only [keyLE,Bool.or_eq_true,decide_eq_true_eq]
    exact le_total _ _
  simpa only [keyLE,decide_eq_true_eq] using List.pairwise_mergeSort ht hh ts

theorem sorting_permutation (indices : Fin 5 → Fin 13) :
    ∃ e : Equiv.Perm (Fin 5), ∀ i j : Fin 5, i.val < j.val → indices (e i) ≤ indices (e j) := by
  let sl := (List.finRange 5).mergeSort (keyLE indices)
  have hp : sl.Perm (List.finRange 5) := List.mergeSort_perm _ _
  have hl : sl.length=5 := by simpa using hp.length_eq
  have hn : sl.Nodup := hp.nodup_iff.mpr (List.nodup_finRange 5)
  let f : Fin 5 → Fin 5 := fun i => sl.get ⟨i.val,by rw [hl];exact i.isLt⟩
  have hf : Function.Bijective f := by
    constructor
    · intro i j hij
      have hv := congrArg Fin.val (hn.injective_get hij)
      exact Fin.ext hv
    · intro a
      have hm : a∈sl := hp.mem_iff.mpr (by simp)
      obtain ⟨i,hi⟩ := List.mem_iff_get.mp hm
      exact ⟨⟨i.val,by have := i.isLt;omega⟩,hi⟩
  refine ⟨Equiv.ofBijective f hf,?_⟩
  intro i j hij
  exact List.pairwise_iff_getElem.mp (sorted_pairwise indices (List.finRange 5)) i.val j.val
    (by change i.val < sl.length;rw [hl];exact i.isLt)
    (by change j.val < sl.length;rw [hl];exact j.isLt) hij

theorem sorted_actual_column_factorization (M : Matrix (Fin 25) (Fin 13) F2) (hr : M.rank ≤ 5) :
    ∃ indices : Fin 5 → Fin 13, ∃ B : Matrix (Fin 25) (Fin 5) F2,
      ∃ Z : Matrix (Fin 5) (Fin 13) F2,
      M=B*Z ∧ (∀ r d, B r d=M r (indices d)) ∧
      (∀ i j : Fin 5, i.val < j.val → indices i ≤ indices j) := by
  obtain ⟨indices,B,Z,hm,hb⟩ := actual_column_factorization M hr
  obtain ⟨e,ho⟩ := sorting_permutation indices
  let B' : Matrix (Fin 25) (Fin 5) F2 := fun r d => B r (e d)
  let Z' : Matrix (Fin 5) (Fin 13) F2 := fun d s => Z (e d) s
  refine ⟨fun d => indices (e d),B',Z',?_,?_,ho⟩
  · rw [hm]
    ext r s
    rw [Matrix.mul_apply,Matrix.mul_apply]
    exact (Equiv.sum_comp e (fun d => B r d*Z d s)).symm
  · intro r d
    exact hb r (e d)

#print axioms actual_column_factorization
#print axioms sorting_permutation
#print axioms sorted_actual_column_factorization
end
end TanukiP62.HankelColumnBasis
