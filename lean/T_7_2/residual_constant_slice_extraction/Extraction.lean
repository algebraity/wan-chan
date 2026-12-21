import T_7_2.encoding_semantics.Quotient
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Ring

open scoped BigOperators
namespace TanukiT72.ResidualConstantSliceExtraction
noncomputable section
set_option maxHeartbeats 0

/-- An ordinary formula for the whole coefficient tensor, with independent factors. -/
def Exact {A B C S : Type*} [Fintype S] (T : A → B → C → F2)
    (u : S → A → F2) (v : S → B → F2) (w : S → C → F2) : Prop :=
  ∀ i j k, (∑ s, u s i * v s j * w s k) = T i j k

def outputFunctional {C : Type*} [Fintype C] (q w : C → F2) : F2 :=
  ∑ k, q k * w k

theorem binary_add_self (x : F2) : x + x = 0 := by
  have h : ∀ x : F2, x+x=0 := by decide +kernel
  exact h x

theorem binary_zero_or_one (x : F2) : x=0 ∨ x=1 := by
  have h : ∀ x : F2, x=0 ∨ x=1 := by decide +kernel
  exact h x

theorem functional_add {C : Type*} [Fintype C] (q a b : C → F2) :
    outputFunctional q (fun k => a k+b k) = outputFunctional q a+outputFunctional q b := by
  simp only [outputFunctional, mul_add, Finset.sum_add_distrib]

theorem functional_scale {C : Type*} [Fintype C] (q a : C → F2) (x : F2) :
    outputFunctional q (fun k => x*a k) = x*outputFunctional q a := by
  simp only [outputFunctional, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k _
  ring

theorem contract_exact {A B C S : Type*} [Fintype C] [Fintype S]
    (T : A → B → C → F2) (u : S → A → F2) (v : S → B → F2)
    (w : S → C → F2) (q : C → F2) (h : Exact T u v w) (i : A) (j : B) :
    (∑ s, u s i*v s j*outputFunctional q (w s)) = ∑ k, q k*T i j k := by
  simp only [outputFunctional, Finset.mul_sum]
  rw [Finset.sum_comm]
  simp_rw [← h i j]
  simp only [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k _
  apply Finset.sum_congr rfl
  intro s _
  ring

def Retained {S : Type*} (j : S) := {s : S // s≠j}
noncomputable instance retainedFintype {S : Type*} [Fintype S] (j : S) :
    Fintype (Retained j) := by
  classical
  unfold Retained
  infer_instance

def adjusted {C S : Type*} (w : S → C → F2) (l : S → F2) (j : S) : S → C → F2 :=
  fun s k => w s k+l s*w j k

/-- Replacement of one pair gives equality of every original coefficient. -/
theorem replacement_identity {A B C S : Type*} [Fintype S]
    (u : S → A → F2) (v : S → B → F2) (w : S → C → F2)
    (l : S → F2) (j : S) (hj : l j=1)
    (a : A → F2) (b : B → F2)
    (hs : ∀ i k, (∑ s, u s i*v s k*l s)=a i*b k) (i : A) (k : B) (o : C) :
    a i*b k*w j o+
      (∑ s : Retained j, u s.val i*v s.val k*adjusted w l j s.val o) =
      ∑ s, u s i*v s k*w s o := by
  classical
  have hz : u j i*v j k*adjusted w l j j o=0 := by
    simp only [adjusted, hj, one_mul, binary_add_self, mul_zero]
  have hr : (∑ s : Retained j, u s.val i*v s.val k*adjusted w l j s.val o) =
      ∑ s, u s i*v s k*adjusted w l j s o := by
    change (∑ s : {s : S // s≠j}, u s.val i*v s.val k*adjusted w l j s.val o)=_
    rw [← Finset.sum_subtype (Finset.univ.erase j) (by simp)
      (fun s : S => u s i*v s k*adjusted w l j s o)]
    have ht := Finset.sum_erase_add (Finset.univ : Finset S)
      (fun s => u s i*v s k*adjusted w l j s o) (Finset.mem_univ j)
    simpa only [hz, add_zero] using ht
  rw [hr]
  have ha : (∑ s, u s i*v s k*adjusted w l j s o) =
      (∑ s, u s i*v s k*w s o)+(∑ s, u s i*v s k*l s)*w j o := by
    simp only [adjusted, mul_add, Finset.sum_add_distrib, Finset.sum_mul, mul_assoc]
  rw [ha, hs i k]
  have hx := binary_add_self (a i*b k*w j o)
  linear_combination hx

theorem retained_outputs_annihilated {C S : Type*} [Fintype C]
    (q : C → F2) (w : S → C → F2) (j : S)
    (hj : outputFunctional q (w j)=1) (s : S) :
    outputFunctional q (adjusted w (fun s => outputFunctional q (w s)) j s)=0 := by
  change outputFunctional q
    (fun k => w s k+outputFunctional q (w s)*w j k)=0
  rw [functional_add, functional_scale, hj, mul_one, binary_add_self]

theorem equal_output_deleted {C S : Type*} (w : S → C → F2)
    (l : S → F2) (j s : S) (he : w s=w j) (hl : l s=1) :
    adjusted w l j s=0 := by
  funext k
  simp [adjusted, he, hl, binary_add_self]

theorem nonzero_slice_has_term {A B S : Type*} [Fintype S]
    (u : S → A → F2) (v : S → B → F2) (l : S → F2)
    (a : A → F2) (b : B → F2)
    (hs : ∀ i j, (∑ s, u s i*v s j*l s)=a i*b j)
    (hn : ∃ i j, a i*b j≠0) : ∃ s, l s=1 := by
  classical
  by_contra h
  have hl : ∀ s, l s=0 := by
    intro s
    rcases binary_zero_or_one (l s) with hz | ho
    · exact hz
    · exact False.elim (h ⟨s,ho⟩)
  obtain ⟨i,j,hij⟩ := hn
  have he := hs i j
  simp only [hl, mul_zero, Finset.sum_const_zero] at he
  exact hij he.symm

/-- The general extraction theorem; the selected output, rather than a new output,
    supplies the one-dimensional quotient parameter. -/
theorem rank_one_slice_extraction {A B C S : Type*} [Fintype C] [Fintype S]
    (T : A → B → C → F2) (u : S → A → F2) (v : S → B → F2)
    (w : S → C → F2) (q : C → F2) (a : A → F2) (b : B → F2)
    (h : Exact T u v w)
    (hs : ∀ i j, (∑ k, q k*T i j k)=a i*b j)
    (hn : ∃ i j, a i*b j≠0) :
    ∃ j : S, outputFunctional q (w j)=1 ∧
      (∀ i k o, a i*b k*w j o+
        (∑ s : Retained j, u s.val i*v s.val k*
          adjusted w (fun t => outputFunctional q (w t)) j s.val o)=T i k o) ∧
      ∀ s, outputFunctional q
        (adjusted w (fun t => outputFunctional q (w t)) j s)=0 := by
  have hc : ∀ i k, (∑ s, u s i*v s k*outputFunctional q (w s))=a i*b k :=
    fun i k => (contract_exact T u v w q h i k).trans (hs i k)
  obtain ⟨j,hj⟩ := nonzero_slice_has_term u v _ a b hc hn
  refine ⟨j,hj,?_,retained_outputs_annihilated q w j hj⟩
  intro i k o
  exact (replacement_identity u v w _ j hj a b hc i k o).trans (h i k o)

#print axioms replacement_identity
#print axioms retained_outputs_annihilated
#print axioms equal_output_deleted
#print axioms nonzero_slice_has_term
#print axioms rank_one_slice_extraction
end
end TanukiT72.ResidualConstantSliceExtraction
