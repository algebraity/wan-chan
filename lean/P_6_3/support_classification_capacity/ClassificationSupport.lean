import P_6_3.compact_support_averaging_lower_bound.Averaging
import P_6_3.factor_class_capacity.FactorClassCapacity

namespace TanukiP63.SupportClassCap
open Support FactorClassCapacity
noncomputable section
set_option maxHeartbeats 0

/-- Two specified inactive positions contradict support13 in a14-position formula. -/
theorem no_two_inactive_thirteen {d : Nat} (u : Fin 14 → VecIn)
    (e : Fin d → VecIn) (hbound : 13 ≤ count u e)
    (s t : Fin 14) (hst : s ≠ t)
    (hs : ∀ a, linearEval (u s) (e a) = 0)
    (ht : ∀ a, linearEval (u t) (e a) = 0) : False := by
  classical
  have hi : ∀ z ∈ ({s,t} : Finset (Fin 14)), ¬Active u e z := by
    intro z hz ha
    obtain ⟨a,ha⟩ := ha
    simp only [Finset.mem_insert,Finset.mem_singleton] at hz
    rcases hz with rfl | rfl
    · exact ha (hs a)
    · exact ha (ht a)
  have hh := support_plus_inactive_le u e ({s,t} : Finset (Fin 14)) hi
  rw [Finset.card_pair hst] at hh
  omega

/-- Three specified inactive positions contradict support12 in a14-position formula. -/
theorem no_three_inactive_twelve {d : Nat} (u : Fin 14 → VecIn)
    (e : Fin d → VecIn) (hbound : 12 ≤ count u e)
    (s t z : Fin 14) (hst : s ≠ t) (hsz : s ≠ z) (htz : t ≠ z)
    (hs : ∀ a, linearEval (u s) (e a) = 0)
    (ht : ∀ a, linearEval (u t) (e a) = 0)
    (hz : ∀ a, linearEval (u z) (e a) = 0) : False := by
  classical
  have hi : ∀ y ∈ ({s,t,z} : Finset (Fin 14)), ¬Active u e y := by
    intro y hy ha
    obtain ⟨a,ha⟩ := ha
    simp only [Finset.mem_insert,Finset.mem_singleton] at hy
    rcases hy with rfl | rfl | rfl
    · exact ha (hs a)
    · exact ha (ht a)
    · exact ha (hz a)
  have hh := support_plus_inactive_le u e ({s,t,z} : Finset (Fin 14)) hi
  have hcard : ({s,t,z} : Finset (Fin 14)).card = 3 := by simp [hst,hsz,htz]
  rw [hcard] at hh
  omega

/-- The finite row/class table, support bounds, and pair scope are all
premises. No particular table or tensor coefficient is decided here. -/
theorem classification_capacities {n : Nat}
    (u : Fin 14 → VecIn) (rows : Fin n → VecIn) (classes : Fin n → Fin 8)
    (representation : Fin 14 → Fin n)
    (hrows : ∀ s, u s = rows (representation s))
    (kernels : Fin n → Fin 5 → VecIn)
    (hkernel : ∀ i, (if (classes i).val < 4 then 13 else 12) ≤ count u (kernels i))
    (hzero : ∀ i a, linearEval (rows i) (kernels i a) = 0)
    (hpairs : ∀ i j, i ≠ j → classes i = classes j → (classes i).val < 4 →
      ∃ e : Fin 4 → VecIn, 13 ≤ count u e ∧
        (∀ a, linearEval (rows i) (e a) = 0) ∧
        (∀ a, linearEval (rows j) (e a) = 0))
    (heval : ∀ i j, classes i = classes j → 4 ≤ (classes i).val → i = j) :
    ∀ c, (fiber (fun s => classes (representation s)) c).card ≤ capacity c := by
  classical
  intro c
  by_cases hc : c.val < 4
  · rw [capacity, if_pos hc]
    apply Finset.card_le_one.mpr
    intro s hs t ht
    have hs' : classes (representation s) = c := by
      simpa only [fiber,Finset.mem_filter,Finset.mem_univ,true_and] using hs
    have ht' : classes (representation t) = c := by
      simpa only [fiber,Finset.mem_filter,Finset.mem_univ,true_and] using ht
    by_contra hst
    have hclass : classes (representation s) = classes (representation t) := hs'.trans ht'.symm
    have hcolor : (classes (representation s)).val < 4 := by rw [hs']; exact hc
    by_cases hij : representation s = representation t
    · have hb : 13 ≤ count u (kernels (representation s)) := by
        simpa only [if_pos hcolor] using hkernel (representation s)
      apply no_two_inactive_thirteen u (kernels (representation s)) hb s t hst
      · intro a
        rw [hrows s]
        exact hzero (representation s) a
      · intro a
        rw [hrows t, ← hij]
        exact hzero (representation s) a
    · obtain ⟨e,hb,hs0,ht0⟩ := hpairs (representation s) (representation t) hij hclass hcolor
      apply no_two_inactive_thirteen u e hb s t hst
      · intro a
        rw [hrows s]
        exact hs0 a
      · intro a
        rw [hrows t]
        exact ht0 a
  · rw [capacity, if_neg hc]
    by_contra hn
    have hgt : 2 < (fiber (fun s => classes (representation s)) c).card := by omega
    obtain ⟨s,t,z,hs,ht,hz,hst,hsz,htz⟩ := Finset.two_lt_card_iff.mp hgt
    have hs' : classes (representation s) = c := by
      simpa only [fiber,Finset.mem_filter,Finset.mem_univ,true_and] using hs
    have ht' : classes (representation t) = c := by
      simpa only [fiber,Finset.mem_filter,Finset.mem_univ,true_and] using ht
    have hz' : classes (representation z) = c := by
      simpa only [fiber,Finset.mem_filter,Finset.mem_univ,true_and] using hz
    have hcolor : 4 ≤ (classes (representation s)).val := by rw [hs']; omega
    have hstrow := heval (representation s) (representation t) (hs'.trans ht'.symm) hcolor
    have hszrow := heval (representation s) (representation z) (hs'.trans hz'.symm) hcolor
    have hb : 12 ≤ count u (kernels (representation s)) := by
      simpa only [if_neg (by omega : ¬(classes (representation s)).val < 4)] using
        hkernel (representation s)
    apply no_three_inactive_twelve u (kernels (representation s)) hb s t z hst hsz htz
    · intro a
      rw [hrows s]
      exact hzero (representation s) a
    · intro a
      rw [hrows t, ← hstrow]
      exact hzero (representation s) a
    · intro a
      rw [hrows z, ← hszrow]
      exact hzero (representation s) a

/-- A complete actual-row representation plus closed support premises gives
the contradiction. Nonzero projective normalization supplies representation
in the eventual tensor-specific bridge, rather than being assumed here. -/
theorem no_fourteen_from_support {n : Nat}
    (u : Fin 14 → VecIn) (rows : Fin n → VecIn) (classes : Fin n → Fin 8)
    (hrows : ∀ s, ∃ i, u s = rows i)
    (kernels : Fin n → Fin 5 → VecIn)
    (hkernel : ∀ i, (if (classes i).val < 4 then 13 else 12) ≤ count u (kernels i))
    (hzero : ∀ i a, linearEval (rows i) (kernels i a) = 0)
    (hpairs : ∀ i j, i ≠ j → classes i = classes j → (classes i).val < 4 →
      ∃ e : Fin 4 → VecIn, 13 ≤ count u e ∧
        (∀ a, linearEval (rows i) (e a) = 0) ∧
        (∀ a, linearEval (rows j) (e a) = 0))
    (heval : ∀ i j, classes i = classes j → 4 ≤ (classes i).val → i = j) : False := by
  let representation : Fin 14 → Fin n := fun s => Classical.choose (hrows s)
  have hr : ∀ s, u s = rows (representation s) := fun s => Classical.choose_spec (hrows s)
  exact no_fourteen_classification (fun s => classes (representation s))
    (classification_capacities u rows classes representation hr kernels hkernel hzero hpairs heval)

/-- This version connects the table classes to a classifier on ACTUAL field
rows. It is the bridge needed by the frozen Boolean label extension. -/
theorem actual_classifier_capacities {n : Nat}
    (u : Fin 14 → VecIn) (rows : Fin n → VecIn) (classes : Fin n → Fin 8)
    (classify : VecIn → Fin 8) (hclasses : ∀ i, classify (rows i) = classes i)
    (hrows : ∀ s, ∃ i, u s = rows i)
    (kernels : Fin n → Fin 5 → VecIn)
    (hkernel : ∀ i, (if (classes i).val < 4 then 13 else 12) ≤ count u (kernels i))
    (hzero : ∀ i a, linearEval (rows i) (kernels i a) = 0)
    (hpairs : ∀ i j, i ≠ j → classes i = classes j → (classes i).val < 4 →
      ∃ e : Fin 4 → VecIn, 13 ≤ count u e ∧
        (∀ a, linearEval (rows i) (e a) = 0) ∧
        (∀ a, linearEval (rows j) (e a) = 0))
    (heval : ∀ i j, classes i = classes j → 4 ≤ (classes i).val → i = j) :
    ∀ c, (fiber (fun s => classify (u s)) c).card ≤ capacity c := by
  let representation : Fin 14 → Fin n := fun s => Classical.choose (hrows s)
  have hr : ∀ s, u s = rows (representation s) := fun s => Classical.choose_spec (hrows s)
  have hlabel : (fun s => classify (u s)) = (fun s => classes (representation s)) := by
    funext s
    rw [hr s,hclasses (representation s)]
  rw [hlabel]
  exact classification_capacities u rows classes representation hr kernels hkernel hzero hpairs heval

/-- The existing ternary reads and exact sorted364 digit rows enter as
actual field rows, not integer row labels. All finite table premises remain
explicit, and all new112 Boolean labels preserve the old assignment. -/
theorem labels_from_support
    (u : Ternary.InputTrits) (hu : ∀ s i, Ternary.Domain (u s i))
    (classify : VecIn → Fin 8)
    (rows : Fin 364 → Fin 6 → Fin 3) (classes : Fin 364 → Fin 8)
    (hclasses : ∀ i, classify (digitsRow (rows i)) = classes i)
    (hrows : ∀ s, ∃ i, (fun j => Ternary.read (u s j)) = digitsRow (rows i))
    (kernels : Fin 364 → Fin 5 → VecIn)
    (hkernel : ∀ i, (if (classes i).val < 4 then 13 else 12) ≤
      count (fun s j => Ternary.read (u s j)) (kernels i))
    (hzero : ∀ i a, linearEval (digitsRow (rows i)) (kernels i a) = 0)
    (hpairs : ∀ i j, i ≠ j → classes i = classes j → (classes i).val < 4 →
      ∃ e : Fin 4 → VecIn, 13 ≤ count (fun s k => Ternary.read (u s k)) e ∧
        (∀ a, linearEval (digitsRow (rows i)) (e a) = 0) ∧
        (∀ a, linearEval (digitsRow (rows j)) (e a) = 0))
    (heval : ∀ i j, classes i = classes j → 4 ≤ (classes i).val → i = j) :
    ∃ labels : Labels, ExactlyOne labels ∧ MatchCNF u labels rows classes ∧ CapacityCNF labels := by
  apply label_extension u hu classify rows classes hclasses
  exact actual_classifier_capacities (fun s j => Ternary.read (u s j))
    (fun i => digitsRow (rows i)) classes classify hclasses hrows
    kernels hkernel hzero hpairs heval

#print axioms no_two_inactive_thirteen
#print axioms no_three_inactive_twelve
#print axioms classification_capacities
#print axioms no_fourteen_from_support
#print axioms actual_classifier_capacities
#print axioms labels_from_support
end
end TanukiP63.SupportClassCap
