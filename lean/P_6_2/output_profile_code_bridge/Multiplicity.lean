import P_6_2.output_profile_code_bridge.MatrixSyndrome

open scoped BigOperators
namespace TanukiP62.OutputProfileCode
noncomputable section
set_option maxHeartbeats 0

theorem excess_identity {ι : Type} [Fintype ι] (n : ι → Nat) (hn : ∀ i, 0<n i) :
    (∑ i, n i)=Fintype.card ι+∑ i, (n i-1) := by
  calc
    _ = ∑ i, (1+(n i-1)) := Finset.sum_congr rfl (fun i _ => by have := hn i;omega)
    _ = _ := by rw [Finset.sum_add_distrib];simp

theorem multiplicities_at_card {ι : Type} [Fintype ι] (n : ι → Nat)
    (hn : ∀ i, 0<n i) (hs : (∑ i, n i)≤Fintype.card ι) : ∀ i, n i=1 := by
  have he := excess_identity n hn
  intro i
  have hi : n i-1 ≤ ∑ j, (n j-1) :=
    Finset.single_le_sum (f := fun j => n j-1) (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)
  have hp := hn i
  omega

theorem multiplicities_at_card_add_one {ι : Type} [Fintype ι] (n : ι → Nat)
    (hn : ∀ i, 0<n i) (hs : (∑ i, n i)≤Fintype.card ι+1) :
    (∀ i, n i=1) ∨ ∃ d, n d=2 ∧ ∀ i, i≠d → n i=1 := by
  classical
  have he := excess_identity n hn
  by_cases hall : ∀ i, n i=1
  · exact Or.inl hall
  · right
    push Not at hall
    obtain ⟨d,hd⟩ := hall
    have hpd := hn d
    have hsd : n d-1 ≤ ∑ j, (n j-1) :=
      Finset.single_le_sum (f := fun j => n j-1) (fun _ _ => Nat.zero_le _) (Finset.mem_univ d)
    have hdouble : n d=2 := by omega
    refine ⟨d,hdouble,?_⟩
    intro i hid
    have herase := Finset.sum_erase_add Finset.univ (fun j => n j-1) (Finset.mem_univ d)
    have his : n i-1 ≤ ∑ j ∈ Finset.univ.erase d, (n j-1) :=
      Finset.single_le_sum (f := fun j => n j-1) (fun _ _ => Nat.zero_le _) (by simp [hid])
    have hpi := hn i
    omega

theorem twelve_multiplicity_cases (x : OutputProfile.Rows)
    (hcard : Fintype.card (RowType x)=12) :
    (∀ r : RowType x, multiplicity x r.val=1) ∨
    ∃ d : RowType x, multiplicity x d.val=2 ∧
      ∀ r : RowType x, r≠d → multiplicity x r.val=1 := by
  apply multiplicities_at_card_add_one (fun r : RowType x => multiplicity x r.val)
    (multiplicity_positive x)
  rw [hcard]
  exact total_multiplicity_le x

theorem thirteen_multiplicities (x : OutputProfile.Rows)
    (hcard : Fintype.card (RowType x)=13) : ∀ r : RowType x, multiplicity x r.val=1 := by
  apply multiplicities_at_card (fun r : RowType x => multiplicity x r.val)
    (multiplicity_positive x)
  rw [hcard]
  exact total_multiplicity_le x

#print axioms excess_identity
#print axioms multiplicities_at_card
#print axioms multiplicities_at_card_add_one
#print axioms twelve_multiplicity_cases
#print axioms thirteen_multiplicities
end
end TanukiP62.OutputProfileCode
