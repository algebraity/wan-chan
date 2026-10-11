import C_6_2.local_hyperplane_profiles.Profiles
import C_6_2.local_hyperplane_rank_8_direct.Native
import Mathlib.Logic.Equiv.Basic
import Mathlib.Logic.Equiv.Fintype

namespace TanukiC62.HyperplaneProfiles
noncomputable section
open scoped BigOperators

 theorem count_ofFn_sum {n : Nat} (f : Fin n → Param) (a : Param) :
    (List.ofFn f).count a = ∑ i, if f i = a then 1 else 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.ofFn_succ, List.count_cons, Fin.sum_univ_succ, ih]
    simp only [beq_iff_eq, Nat.add_comm]

 theorem fiber_card {n : Nat} (f : Fin n → Param) (a : Param) :
    Fintype.card {i // f i = a} = (List.ofFn f).count a := by
  rw [count_ofFn_sum, Fintype.card_subtype]
  rw [Finset.card_eq_sum_ones, Finset.sum_filter]

 theorem permutation_of_ofFn_perm {n : Nat} (f g : Fin n → Param)
    (h : (List.ofFn f).Perm (List.ofFn g)) :
    ∃ e : Equiv.Perm (Fin n), ∀ i, f (e i) = g i := by
  have hc (a : Param) : Fintype.card {i // f i = a} = Fintype.card {i // g i = a} := by
    rw [fiber_card, fiber_card]
    exact h.count_eq a
  let ef (a : Param) : {i // f i = a} ≃ {i // g i = a} := Fintype.equivOfCardEq (hc a)
  let e : Equiv.Perm (Fin n) := Equiv.ofFiberEquiv ef
  refine ⟨e.symm, ?_⟩
  intro i
  have he := Equiv.ofFiberEquiv_map ef (e.symm i)
  change g (e (e.symm i)) = f (e.symm i) at he
  simpa using he.symm

 def canonicalFn (k : Fin 7) (i : Fin 7) : Param :=
   ((canonical k)[i.val]?).getD 0

 theorem canonicalFn_ofFn : ∀ k : Fin 7, List.ofFn (canonicalFn k) = canonical k := by decide

 theorem forms_reordered (f : Fin 7 → Param)
    (h : ∀ a, rho a ≤ weight (List.ofFn f) a) :
    ∃ k : Fin 7, ∃ e : Equiv.Perm (Fin 7), ∀ i, f (e i) = canonicalFn k i := by
  obtain ⟨k, hk⟩ := forms_perm_canonical (List.ofFn f) (by simp) h
  rw [← canonicalFn_ofFn k] at hk
  obtain ⟨e, he⟩ := permutation_of_ofFn_perm f (canonicalFn k) hk
  exact ⟨k,e,he⟩

 theorem exact_reindexed {na nb nc r : Nat}
    (t : TanukiC62.LocalGeneric.Tensor na nb nc)
    (u : Fin r → TanukiC62.LocalGeneric.Vector na)
    (v : Fin r → TanukiC62.LocalGeneric.Vector nb)
    (w : Fin r → TanukiC62.LocalGeneric.Vector nc)
    (h : TanukiC62.LocalGeneric.Exact t u v w) (e : Equiv.Perm (Fin r)) :
    TanukiC62.LocalGeneric.Exact t (u ∘ e) (v ∘ e) (w ∘ e) := by
  intro i j k
  have hs := Equiv.sum_comp e (fun s => u s i * v s j * w s k)
  simpa only [Function.comp_apply] using hs.trans (h i j k)

 open TanukiC62.LocalGeneric TanukiC62.LocalB

 theorem dot_indicator : ∀ a h : Param,
     (if evaluate (mask h.val : Vector 3) (mask a.val) = 1 then 1 else 0) = dot a h := by decide

 theorem mask_active_card_eq_weight (f : Fin 7 → Param) (a : Param) :
    Fintype.card {s : Fin 7 // evaluate (mask (f s).val : Vector 3) (mask a.val) = 1} =
      weight (List.ofFn f) a := by
   rw [Fintype.card_subtype, Finset.card_eq_sum_ones, Finset.sum_filter]
   unfold weight
   rw [List.map_ofFn, Fin.sum_ofFn]
   apply Finset.sum_congr rfl
   intro s _
   exact dot_indicator a (f s)

 theorem exact_h_weights (f : Fin 7 → Param) (v w : Fin 7 → Vector 4)
     (h : Exact hTensor (fun s => mask (f s).val) v w) :
     ∀ a, rho a ≤ weight (List.ofFn f) a := by
   intro a
   rw [← mask_active_card_eq_weight]
   exact (h_rank_lower a).trans (active_rank_bound hTensor _ v w h (mask a.val))

 /-- Every actual seven-term H formula can be reordered into one of seven
 canonical first-form lists, including the required repeated forms. -/
 theorem exact_h_reordered (u : Fin 7 → Vector 3) (v w : Fin 7 → Vector 4)
     (h : Exact hTensor u v w) :
     ∃ k : Fin 7, ∃ e : Equiv.Perm (Fin 7),
       (∀ s, u (e s) = mask (canonicalFn k s).val) ∧
       Exact hTensor (u ∘ e) (v ∘ e) (w ∘ e) := by
   choose f hf using (fun s => masks3_surjective (u s))
   have hu : u = fun s => mask (f s).val := by
     funext s
     exact (hf s).symm
   have hw : ∀ a, rho a ≤ weight (List.ofFn f) a := by
     apply exact_h_weights f v w
     rw [← hu]
     exact h
   obtain ⟨k,e,he⟩ := forms_reordered f hw
   refine ⟨k,e,?_,exact_reindexed hTensor u v w h e⟩
   intro s
   simp only [hu, he s]

#print axioms exact_h_reordered

#print axioms forms_reordered
#print axioms exact_reindexed
end
end TanukiC62.HyperplaneProfiles
