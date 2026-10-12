import Mathlib.Data.Finset.Powerset
import Mathlib.Data.List.NodupEquivFin
import Mathlib.Data.Fintype.EquivFin

namespace TanukiP62.RawSyndromeCover
noncomputable section

/-- Exact cardinality and distinct checked members certify exhaustive
coverage without proving any executable enumeration or minimum algorithm. -/
theorem exhaustive_list {α : Type*} [DecidableEq α] (domain : Finset α) (xs : List α)
    (hn : xs.Nodup) (hm : ∀ x ∈ xs,x ∈ domain) (hc : xs.length=domain.card) :
    xs.toFinset=domain := by
  apply Finset.eq_of_subset_of_card_le
  · intro x hx
    exact hm x (List.mem_toFinset.mp hx)
  · rw [List.toFinset_card_of_nodup hn,hc]

/-- A chunk dispatcher may be used without flattening its literals into one
large array. Membership, injectivity and the exact cardinality suffice. -/
theorem exhaustive_function {α : Type*} [DecidableEq α] (domain : Finset α)
    (N : Nat) (f : Fin N → α) (hi : Function.Injective f)
    (hm : ∀ i,f i ∈ domain) (hc : N=domain.card) :
    ∀ x ∈ domain,∃ i,f i=x := by
  have hs : Finset.univ.image f⊆domain := by
    intro x hx
    obtain ⟨i,_,he⟩ := Finset.mem_image.mp hx
    rw [← he]
    exact hm i
  have he : Finset.univ.image f=domain := by
    apply Finset.eq_of_subset_of_card_le hs
    rw [Finset.card_image_of_injective _ hi,Finset.card_univ,Fintype.card_fin,hc]
  intro x hx
  rw [← he] at hx
  obtain ⟨i,_,h⟩ := Finset.mem_image.mp hx
  exact ⟨i,h⟩

/-- The fixed required points are disjoint from the available choices. -/
def choiceDomain {α : Type*} [DecidableEq α] (required available : Finset α) (k : Nat) : Finset (Finset α) :=
  (available.powersetCard k).image (fun t => required ∪ t)

theorem choice_domain_card {α : Type*} [DecidableEq α]
    (required available : Finset α) (k : Nat) (hd : Disjoint required available) :
    (choiceDomain required available k).card=available.card.choose k := by
  unfold choiceDomain
  rw [Finset.card_image_of_injOn,Finset.card_powersetCard]
  intro s hs t ht he
  have hsa : s ⊆ available := (Finset.mem_powersetCard.mp hs).1
  have hta : t ⊆ available := (Finset.mem_powersetCard.mp ht).1
  have hds : Disjoint s required := (hd.mono_right hsa).symm
  have hdt : Disjoint t required := (hd.mono_right hta).symm
  have h := congrArg (fun u : Finset α => u \ required) he
  rw [Finset.union_sdiff_left,Finset.union_sdiff_left,
    Finset.sdiff_eq_self_iff_disjoint.mpr hds,Finset.sdiff_eq_self_iff_disjoint.mpr hdt] at h
  exact h

theorem choice_domain_member {α : Type*} [DecidableEq α]
    (required available singleton : Finset α) (k : Nat)
    (hr : required ⊆ singleton) (ha : singleton \ required ⊆ available)
    (hc : singleton.card=required.card+k) : singleton ∈ choiceDomain required available k := by
  unfold choiceDomain
  apply Finset.mem_image.mpr
  refine ⟨singleton \ required,Finset.mem_powersetCard.mpr ⟨ha,?_⟩,?_⟩
  · rw [Finset.card_sdiff_of_subset hr,hc]
    omega
  · exact Finset.union_sdiff_of_subset hr

theorem exhaustive_choices {α : Type*} [DecidableEq α]
    (required available : Finset α) (k : Nat) (hd : Disjoint required available)
    (xs : List (Finset α)) (hn : xs.Nodup)
    (hm : ∀ s ∈ xs,s ∈ choiceDomain required available k)
    (hc : xs.length=available.card.choose k) :
    xs.toFinset=choiceDomain required available k := by
  apply exhaustive_list _ xs hn hm
  rwa [choice_domain_card required available k hd]

/-- After complete coverage, a checked true-violation-or-transport witness
for each listed row gives a transport for every necessary raw choice. -/
theorem transport_of_exhaustive_cover {α β : Type*} [DecidableEq α]
    (domain : Finset α) (xs : List α) (hn : xs.Nodup) (hm : ∀ x ∈ xs,x ∈ domain)
    (hc : xs.length=domain.card) (Necessary : α → Prop) (Transport : α → β → Prop)
    (hw : ∀ x ∈ xs,Necessary x → ∃ y,Transport x y)
    (x : α) (hx : x ∈ domain) (hN : Necessary x) : ∃ y,Transport x y := by
  have he := exhaustive_list domain xs hn hm hc
  rw [← he] at hx
  exact hw x (List.mem_toFinset.mp hx) hN

#print axioms exhaustive_list
#print axioms exhaustive_function
#print axioms choice_domain_card
#print axioms choice_domain_member
#print axioms exhaustive_choices
#print axioms transport_of_exhaustive_cover
end
end TanukiP62.RawSyndromeCover
