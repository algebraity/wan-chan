import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18.Absorption
import Sl3Rank.LowerBound

namespace Sl3Rank.Sl3.P3H4Pencil
open Matrix Finset Bits
set_option maxHeartbeats 3000000

/-- A nonzero sum of four full columns forbids a full-support relation. -/
theorem four_column_relation_weight_le_three {ι : Type*}
    (A : Fin 4 → ι → F2) (h : Fin 4 → F2)
    (hsum : (∑ u,A u)≠0) (hrel : (∑ u,h u • A u)=0) :
    (univ.filter fun u => h u=1).card≤3 := by
  classical
  by_contra hn
  have hcard : (univ : Finset (Fin 4)).card≤(univ.filter fun u => h u=1).card := by
    simpa only [Finset.card_univ,Fintype.card_fin] using (show 4≤(univ.filter fun u => h u=1).card by omega)
  have hall := Finset.eq_of_subset_of_card_le (Finset.filter_subset (fun u => h u=1) univ) hcard
  have hone : ∀ u,h u=1 := by
    intro u
    have hu : u∈(univ.filter fun j => h j=1) := by rw [hall];exact mem_univ u
    exact (Finset.mem_filter.1 hu).2
  apply hsum
  simpa only [hone,one_smul] using hrel

/-- The actual full-column multiplicity type (2,1,1) has nonzero total
sum whenever its repeated nonzero column p is nonzero. -/
theorem full_columns_211_sum_ne_zero {ι : Type*} (p q : ι → F2) (hp : p≠0) :
    (∑ u : Fin 4,(![p,p,q,p+q] : Fin 4 → ι → F2) u)≠0 := by
  have heq : (∑ u : Fin 4,(![p,p,q,p+q] : Fin 4 → ι → F2) u)=p := by
    ext i
    simp only [Fin.sum_univ_succ,Fin.sum_univ_zero,Matrix.cons_val_zero,
      Matrix.cons_val_succ,Finset.sum_apply,Pi.add_apply,add_zero]
    calc
      p i+(p i+(q i+(p i+q i)))=(p i+p i)+(q i+q i)+p i := by abel
      _ = p i := by rw [F2.add_self,F2.add_self,zero_add,zero_add]
  rw [heq]
  exact hp

/-- This is the complete full original first-factor relation obtained by
evaluating the second and third inputs at the same physical point. -/
theorem original_middle_third_self_relation {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : Fin 8 → F2) :
    (∑ t,((D.b t ⬝ᵥ x)*(D.c t ⬝ᵥ x)) • D.a t)=0 := by
  ext i
  have hc : D.eval.form (Pi.single i 1) x x=0 := by
    rw [hD,tau_isSymm.form_swap12,tau_isSymm.form_swap23]
    exact tau_alt _ _
  rw [D.form_eval] at hc
  simpa [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,mul_assoc,mul_comm,mul_left_comm] using hc

/-- A selected original relation remains exact when every original term
outside the selected map has zero scalar coefficient. -/
theorem sum_selected_of_zero_off_range {α : Type*} [AddCommMonoid α] {r m : ℕ}
    (g : Fin m → Fin r) (hg : Function.Injective g) (f : Fin r → α)
    (hz : ∀ t,t∉Set.range g → f t=0) : (∑ u,f (g u))=∑ t,f t := by
  classical
  have hs : (∑ t∈(univ : Finset (Fin m)).image g,f t)=∑ t,f t := by
    apply Finset.sum_subset (by intro t ht;exact mem_univ t)
    intro t ht hnot
    apply hz
    rintro ⟨u,rfl⟩
    exact hnot (Finset.mem_image.2 ⟨u,mem_univ _,rfl⟩)
  rw [Finset.sum_image (by intro a ha b hb hab;exact hg hab)] at hs
  exact hs

/-- Derive the four full original H-column relation from the full actual
tensor, without projecting away any original first-factor coordinate. -/
theorem original_H_relation {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : Fin 8 → F2) (h : Fin 4 → Fin r) (hh : Function.Injective h)
    (hC : ∀ u,D.c (h u) ⬝ᵥ x=1)
    (hout : ∀ t,t∉Set.range h → (D.b t ⬝ᵥ x)*(D.c t ⬝ᵥ x)=0) :
    (∑ u,(D.b (h u) ⬝ᵥ x) • D.a (h u))=0 := by
  have hs := sum_selected_of_zero_off_range h hh
    (fun t => ((D.b t ⬝ᵥ x)*(D.c t ⬝ᵥ x)) • D.a t)
    (by intro t ht;rw [hout t ht,zero_smul])
  rw [original_middle_third_self_relation D hD x] at hs
  simpa only [hC,mul_one] using hs

/-- The H4 normal-form data imply the two full original point conditions
used by the pencil obstruction: <=3 outside-G active middle factors, and
an original term active in both middle and third. -/
theorem H_data_gives_outside_count_and_active {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : Fin 8 → F2) (g : Fin 9 → Fin r) (h : Fin 4 → Fin r)
    (hh : Function.Injective h) (hC : ∀ u,D.c (h u) ⬝ᵥ x=1)
    (hzero : ∀ t,t∉Set.range h → (D.b t ⬝ᵥ x)*(D.c t ⬝ᵥ x)=0)
    (hsum : (∑ u,D.a (h u))≠0)
    (hB : ∃ u,D.b (h u) ⬝ᵥ x≠0)
    (hcover : ∀ t,t∉Set.range g → D.b t ⬝ᵥ x=1 → t∈Set.range h) :
    ((univ : Finset (Fin r)).filter fun t => t∉Set.range g ∧ D.b t ⬝ᵥ x=1).card≤3 ∧
    ∃ t,D.b t ⬝ᵥ x=1 ∧ D.c t ⬝ᵥ x=1 := by
  classical
  have hweight := four_column_relation_weight_le_three (fun u => D.a (h u))
    (fun u => D.b (h u) ⬝ᵥ x) hsum (original_H_relation D hD x h hh hC hzero)
  constructor
  · let H := univ.filter fun u => D.b (h u) ⬝ᵥ x=1
    have hsub : (univ.filter fun t => t∉Set.range g ∧ D.b t ⬝ᵥ x=1)⊆H.image h := by
      intro t ht
      obtain ⟨htg,htb⟩ := (Finset.mem_filter.1 ht).2
      obtain ⟨u,rfl⟩ := hcover t htg htb
      exact Finset.mem_image.2 ⟨u,Finset.mem_filter.2 ⟨mem_univ _,htb⟩,rfl⟩
    exact (Finset.card_le_card hsub).trans ((Finset.card_image_le).trans hweight)
  · obtain ⟨u,hu⟩ := hB
    have hu1 : D.b (h u) ⬝ᵥ x=1 := by
      rcases F2.eq_zero_or_eq_one (D.b (h u) ⬝ᵥ x) with h0 | h1
      · exact False.elim (hu h0)
      · exact h1
    exact ⟨h u,hu1,hC u⟩

end Sl3Rank.Sl3.P3H4Pencil
#print axioms Sl3Rank.Sl3.P3H4Pencil.four_column_relation_weight_le_three
#print axioms Sl3Rank.Sl3.P3H4Pencil.original_middle_third_self_relation
#print axioms Sl3Rank.Sl3.P3H4Pencil.sum_selected_of_zero_off_range
#print axioms Sl3Rank.Sl3.P3H4Pencil.original_H_relation
#print axioms Sl3Rank.Sl3.P3H4Pencil.H_data_gives_outside_count_and_active

#print axioms Sl3Rank.Sl3.P3H4Pencil.full_columns_211_sum_ne_zero
