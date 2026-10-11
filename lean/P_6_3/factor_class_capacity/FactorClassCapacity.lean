import P_6_3.projective_factor_normalization.Packet

open scoped BigOperators
namespace TanukiP63.FactorClassCapacity
open Ternary
noncomputable section
set_option maxHeartbeats 0

def capacity (c : Fin 8) : Nat := if c.val < 4 then 1 else 2

def fiber (label : Fin 14 → Fin 8) (c : Fin 8) : Finset (Fin 14) := by
  classical
  exact Finset.univ.filter (fun s => label s = c)

theorem fourteen_eq_fiber_sum (label : Fin 14 → Fin 8) :
    14 = ∑ c : Fin 8, (fiber label c).card := by
  classical
  have hh := Finset.card_eq_sum_card_fiberwise
    (s := (Finset.univ : Finset (Fin 14)))
    (t := (Finset.univ : Finset (Fin 8)))
    (f := label) (fun _ _ => Finset.mem_univ _)
  simpa only [Finset.card_univ,Fintype.card_fin,fiber] using hh

theorem capacity_sum : (∑ c : Fin 8, capacity c) = 12 := by decide

/-- The final counting contradiction uses only the eight proved capacities. -/
theorem no_fourteen_classification (label : Fin 14 → Fin 8)
    (hcap : ∀ c, (fiber label c).card ≤ capacity c) : False := by
  have hh := Finset.sum_le_sum (fun c (_ : c ∈ (Finset.univ : Finset (Fin 8))) => hcap c)
  rw [← fourteen_eq_fiber_sum label,capacity_sum] at hh
  omega

def Labels := Fin 14 → Fin 8 → Bool

def extendLabels (label : Fin 14 → Fin 8) : Labels :=
  fun s c => decide (label s = c)

theorem extend_labels_exact (label : Fin 14 → Fin 8) (s : Fin 14) (c : Fin 8) :
    extendLabels label s c = true ↔ label s = c := by
  simp only [extendLabels,decide_eq_true_eq]

def ExactlyOne (labels : Labels) : Prop :=
  (∀ s, ∃ c, labels s c = true) ∧
  (∀ s c d, c ≠ d → labels s c = false ∨ labels s d = false)

def CapacityCNF (labels : Labels) : Prop :=
  (∀ c : Fin 8, c.val < 4 → ∀ s t : Fin 14, s ≠ t →
    labels s c = false ∨ labels t c = false) ∧
  (∀ c : Fin 8, 4 ≤ c.val → ∀ s t z : Fin 14,
    s ≠ t → s ≠ z → t ≠ z →
    labels s c = false ∨ labels t c = false ∨ labels z c = false)

theorem extend_exactly_one (label : Fin 14 → Fin 8) : ExactlyOne (extendLabels label) := by
  constructor
  · intro s
    exact ⟨label s,(extend_labels_exact label s (label s)).mpr rfl⟩
  · intro s c d hcd
    by_cases hs : label s = c
    · right
      have hn : label s ≠ d := by simpa only [hs] using hcd
      simp [extendLabels,hn]
    · left
      simp [extendLabels,hs]

theorem extend_capacity_cnf (label : Fin 14 → Fin 8)
    (hcap : ∀ c, (fiber label c).card ≤ capacity c) : CapacityCNF (extendLabels label) := by
  classical
  constructor
  · intro c hc s t hst
    by_cases hs : label s = c
    · right
      have ht : label t ≠ c := by
        intro ht
        have hsub : ({s,t} : Finset (Fin 14)) ⊆ fiber label c := by
          intro z hz
          simp only [Finset.mem_insert,Finset.mem_singleton] at hz
          rcases hz with rfl | rfl <;> simp only [fiber,Finset.mem_filter,Finset.mem_univ,true_and] <;> assumption
        have hh := (Finset.card_le_card hsub).trans (hcap c)
        simp only [Finset.card_pair hst,capacity,if_pos hc] at hh
        omega
      simp [extendLabels,ht]
    · left
      simp [extendLabels,hs]
  · intro c hc s t z hst hsz htz
    by_cases hs : label s = c
    · by_cases ht : label t = c
      · right; right
        have hz : label z ≠ c := by
          intro hz
          have hsub : ({s,t,z} : Finset (Fin 14)) ⊆ fiber label c := by
            intro a ha
            simp only [Finset.mem_insert,Finset.mem_singleton] at ha
            rcases ha with rfl | rfl | rfl <;> simp only [fiber,Finset.mem_filter,Finset.mem_univ,true_and] <;> assumption
          have hh := (Finset.card_le_card hsub).trans (hcap c)
          have hcard : ({s,t,z} : Finset (Fin 14)).card = 3 := by simp [hst,hsz,htz]
          rw [hcard] at hh
          simp only [capacity,if_neg (by omega : ¬c.val < 4)] at hh
          omega
        simp [extendLabels,hz]
      · right; left
        simp [extendLabels,ht]
    · left
      simp [extendLabels,hs]

/-- The negative pair and triple clauses impose the corresponding fiber
cardinality bounds on any choice of a true label for each position. -/
theorem capacity_cnf_bounds (labels : Labels) (label : Fin 14 → Fin 8)
    (hselected : ∀ s, labels s (label s) = true) (hc : CapacityCNF labels) :
    ∀ c, (fiber label c).card ≤ capacity c := by
  classical
  intro c
  by_cases hcol : c.val < 4
  · rw [capacity,if_pos hcol]
    apply Finset.card_le_one.mpr
    intro s hs t ht
    have hs' : label s = c := by simpa only [fiber,Finset.mem_filter,Finset.mem_univ,true_and] using hs
    have ht' : label t = c := by simpa only [fiber,Finset.mem_filter,Finset.mem_univ,true_and] using ht
    by_contra hst
    have hst' := hc.1 c hcol s t hst
    have hsTrue : labels s c = true := by rw [← hs']; exact hselected s
    have htTrue : labels t c = true := by rw [← ht']; exact hselected t
    rcases hst' with hz | hz
    · rw [hsTrue] at hz; contradiction
    · rw [htTrue] at hz; contradiction
  · rw [capacity,if_neg hcol]
    by_contra hn
    have hgt : 2 < (fiber label c).card := by omega
    obtain ⟨s,t,z,hs,ht,hz,hst,hsz,htz⟩ := Finset.two_lt_card_iff.mp hgt
    have hs' : label s = c := by simpa only [fiber,Finset.mem_filter,Finset.mem_univ,true_and] using hs
    have ht' : label t = c := by simpa only [fiber,Finset.mem_filter,Finset.mem_univ,true_and] using ht
    have hz' : label z = c := by simpa only [fiber,Finset.mem_filter,Finset.mem_univ,true_and] using hz
    have htr := hc.2 c (by omega) s t z hst hsz htz
    have hsTrue : labels s c = true := by rw [← hs']; exact hselected s
    have htTrue : labels t c = true := by rw [← ht']; exact hselected t
    have hzTrue : labels z c = true := by rw [← hz']; exact hselected z
    rcases htr with hh | hh | hh
    · rw [hsTrue] at hh; contradiction
    · rw [htTrue] at hh; contradiction
    · rw [hzTrue] at hh; contradiction

/-- The abstract label CNF is inconsistent; its use as a tensor obstruction
still requires the field-to-label capacity extension premises. -/
theorem no_label_packet (labels : Labels) (he : ExactlyOne labels)
    (hc : CapacityCNF labels) : False := by
  let label : Fin 14 → Fin 8 := fun s => Classical.choose (he.1 s)
  have ht : ∀ s, labels s (label s) = true := fun s => Classical.choose_spec (he.1 s)
  exact no_fourteen_classification label (capacity_cnf_bounds labels label ht hc)

def digitsRow (digits : Fin 6 → Fin 3) : VecIn := fun i => (digits i).val

def RowMismatch (word : Fin 6 → Trit) (digits : Fin 6 → Fin 3) : Prop :=
  ∃ i, word i (digits i) = false

theorem row_mismatch_exact (word : Fin 6 → Trit) (hd : ∀ i, Domain (word i))
    (digits : Fin 6 → Fin 3) :
    RowMismatch word digits ↔ (fun i => read (word i)) ≠ digitsRow digits := by
  constructor
  · rintro ⟨i,hi⟩ he
    have hh := congrFun he i
    exact ((ProjectiveNormalization.zero_literal_exact _ (hd i) (digits i)).mp hi) hh
  · intro hn
    by_contra hz
    apply hn
    funext i
    have ht : word i (digits i) = true := by
      cases hh : word i (digits i)
      · exact False.elim (hz ⟨i,hh⟩)
      · rfl
    exact (indicator_value_exact _ (hd i) (digits i)).mp ht

def MatchCNF (u : InputTrits) (labels : Labels)
    (rows : Fin 364 → Fin 6 → Fin 3) (classes : Fin 364 → Fin 8) : Prop :=
  ∀ h s, RowMismatch (u s) (rows h) ∨ labels s (classes h) = true

/-- The new labels extend the old assignment without changing any primary or
old auxiliary variable. Finite row-to-class mapping is an explicit premise. -/
theorem extend_match_cnf (u : InputTrits) (hu : ∀ s i, Domain (u s i))
    (classify : VecIn → Fin 8)
    (rows : Fin 364 → Fin 6 → Fin 3) (classes : Fin 364 → Fin 8)
    (hclasses : ∀ h, classify (digitsRow (rows h)) = classes h) :
    MatchCNF u (extendLabels (fun s => classify (fun i => read (u s i)))) rows classes := by
  intro h s
  by_cases he : (fun i => read (u s i)) = digitsRow (rows h)
  · right
    apply (extend_labels_exact _ s (classes h)).mpr
    rw [he,hclasses h]
  · left
    exact (row_mismatch_exact _ (hu s) _).mpr he

/-- Complete actual row representation makes the matching clauses select the
correct class. The finite normalized-row completeness is an explicit premise. -/
theorem match_forces_class (u : InputTrits) (hu : ∀ s i, Domain (u s i))
    (labels : Labels) (classify : VecIn → Fin 8)
    (rows : Fin 364 → Fin 6 → Fin 3) (classes : Fin 364 → Fin 8)
    (hclasses : ∀ h, classify (digitsRow (rows h)) = classes h)
    (hrows : ∀ s, ∃ h, (fun i => read (u s i)) = digitsRow (rows h))
    (hm : MatchCNF u labels rows classes) (s : Fin 14) :
    labels s (classify (fun i => read (u s i))) = true := by
  obtain ⟨h,hr⟩ := hrows s
  rcases hm h s with hz | ht
  · exact False.elim (((row_mismatch_exact _ (hu s) _).mp hz) hr)
  · rw [hr,hclasses h]
    exact ht

theorem label_extension (u : InputTrits) (hu : ∀ s i, Domain (u s i))
    (classify : VecIn → Fin 8)
    (rows : Fin 364 → Fin 6 → Fin 3) (classes : Fin 364 → Fin 8)
    (hclasses : ∀ h, classify (digitsRow (rows h)) = classes h)
    (hcap : ∀ c, (fiber (fun s => classify (fun i => read (u s i))) c).card ≤ capacity c) :
    ∃ labels : Labels, ExactlyOne labels ∧ MatchCNF u labels rows classes ∧ CapacityCNF labels := by
  let lab : Fin 14 → Fin 8 := fun s => classify (fun i => read (u s i))
  exact ⟨extendLabels lab,extend_exactly_one lab,
    extend_match_cnf u hu classify rows classes hclasses,extend_capacity_cnf lab hcap⟩

#print axioms no_fourteen_classification
#print axioms extend_exactly_one
#print axioms extend_capacity_cnf
#print axioms capacity_cnf_bounds
#print axioms no_label_packet
#print axioms row_mismatch_exact
#print axioms extend_match_cnf
#print axioms match_forces_class
#print axioms label_extension
end
end TanukiP63.FactorClassCapacity
