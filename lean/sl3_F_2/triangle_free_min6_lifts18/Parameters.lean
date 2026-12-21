import sl3_F_2.triangle_free_min6_lifts18.Odd

namespace Sl3Rank.TriangleFreeLifts
open Finset Matrix LowWeightDirections TriangleFreeResidual Bits
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

def countForms (q : Fin 5 → Fin 7 → F2) (u : Fin 7 → F2) : ℕ :=
  (univ.filter fun i : Fin 5 => q i ⬝ᵥ u=1).card

theorem countForms_perm (q : Fin 5 → Fin 7 → F2) (p : Equiv.Perm (Fin 5)) (u : Fin 7 → F2) :
    countForms (q ∘ p) u=countForms q u := by
  classical
  unfold countForms
  apply card_bij (fun i _ => p i)
  · intro i hi
    exact mem_filter.2 ⟨mem_univ _,(mem_filter.1 hi).2⟩
  · intro i hi j hj he
    exact p.injective he
  · intro i hi
    refine ⟨p.symm i,?_,p.apply_symm_apply i⟩
    apply mem_filter.2
    refine ⟨mem_univ _,?_⟩
    change q (p (p.symm i)) ⬝ᵥ u=1
    rw [p.apply_symm_apply]
    exact (mem_filter.1 hi).2

noncomputable def liftWeight (k : Fin 2) (q : Fin 5 → Fin 7 → F2) (z : ℕ) : ℕ :=
  let p := input8 z
  let j := countForms q p.2
  if p.1=0 then residualCount k p.2+j else residualCount k p.2+6-j

variable {f : Fin 18 → Fin 8 → F2}

theorem Frame.message_liftWeight (F : Frame f) (p : Equiv.Perm (Fin 5)) (z : ℕ) :
    F.messageWeight z=liftWeight F.kind (F.forms ∘ p) z := by
  unfold Frame.messageWeight liftWeight
  dsimp only
  rw [countForms_perm]
  have he : ∃ s u,input8 z=(s,u) := ⟨(input8 z).1,(input8 z).2,rfl⟩
  obtain ⟨s,u,hsu⟩ := he
  rw [hsu]
  have hc : countForms F.forms u=F.firstCount u := rfl
  rw [hc]
  rcases (by decide +kernel : ∀ s : F2,s=0 ∨ s=1) s with rfl | rfl
  · simp only [ite_true]
    exact F.weight_zero u
  · simp only [show ¬(1 : F2)=0 from by decide +kernel,ite_false]
    have hw := F.weight_one u
    omega

structure Valid (k : Fin 2) (q : Fin 5 → Fin 7 → F2) : Prop where
  ordered : StrictMono (fun i : Fin 5 => (code7 (q i)).val)
  nonzero : ∀ i,q i≠0
  count4 : ∀ u : Fin 7 → F2,residualCount k u=4 → 2≤countForms q u ∧ countForms q u≤4
  noTriple : ∀ x y : ℕ,x<256 → y<256 → x≠y → liftWeight k q x=6 →
    liftWeight k q y=6 → liftWeight k q (x ^^^ y)≠6
  oddRow : ∃ j : Fin 7,(∑ i : Fin 5,q i j)=1

theorem Frame.valid_sorted (F : Frame f) (hnz : ∀ t,f t≠0)
    (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x) (hno : NoSixTriple f) :
    ∃ p : Equiv.Perm (Fin 5),Valid F.kind (F.forms ∘ p) := by
  obtain ⟨p,hp,_⟩ := sorted_forms_exists F (triangle_free_columns_injective f hnz hmin hno)
  refine ⟨p,⟨hp,?_,?_,?_,?_⟩⟩
  · intro i
    exact F.forms_nonzero (triangle_free_columns_injective f hnz hmin hno) (p i)
  · intro u hu
    rw [countForms_perm]
    exact F.weight4_count hmin u hu
  · intro x y hx hy hne hwx hwy
    rw [← F.message_liftWeight p] at hwx hwy ⊢
    exact F.message_no_triple hno hx hy hne hwx hwy
  · obtain ⟨j,hj⟩ := F.odd_row_exists hnz hmin hno
    refine ⟨j,?_⟩
    change (∑ i : Fin 5,F.forms (p i) j)=1
    calc
      (∑ i : Fin 5,F.forms (p i) j) = ∑ i : Fin 5,F.forms i j :=
        Equiv.sum_comp p (fun i : Fin 5 => F.forms i j)
      _ = 1 := hj

/-- Complete normalized35-bit mathematical parameter cover, before finite
blocked-CNF completeness and the336-code equivalence witnesses. -/
theorem valid_parameters_exist_of_cap_unsat (hu : (Sat.toCNF Sat.AffineCap12.encode).Unsat)
    (f : Fin 18 → Fin 8 → F2) (hnz : ∀ t,f t≠0)
    (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x) (hno : NoSixTriple f) :
    ∃ F : Frame f,∃ p : Equiv.Perm (Fin 5),Valid F.kind (F.forms ∘ p) := by
  obtain ⟨F⟩ := frame_exists_of_cap_unsat hu f hnz hmin hno
  obtain ⟨p,hp⟩ := F.valid_sorted hnz hmin hno
  exact ⟨F,p,hp⟩

end Sl3Rank.TriangleFreeLifts
#print axioms Sl3Rank.TriangleFreeLifts.valid_parameters_exist_of_cap_unsat
