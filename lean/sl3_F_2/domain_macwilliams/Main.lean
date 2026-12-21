import Sl3Rank.MacWilliams

namespace Sl3Rank

open Finset Matrix

section Histogram

variable {dim terms : ℕ} (f : Fin terms → Fin dim → F2) (S : Finset (Fin terms))

def fullHistogram (i : ℕ) : ℤ :=
  ((univ.filter fun y : Fin dim → F2 => (suppY f S y).card = i).card : ℤ)

theorem fullHistogram_group (g : ℕ → ℤ) :
    ∑ y : Fin dim → F2, g (suppY f S y).card =
      ∑ i ∈ range (S.card + 1), fullHistogram f S i * g i := by
  have hm : ∀ y ∈ (univ : Finset (Fin dim → F2)), (suppY f S y).card ∈ range (S.card + 1) :=
    fun y _ => mem_range.2 (Nat.lt_succ_of_le (card_le_card (suppY_subset f S y)))
  rw [← sum_fiberwise_of_maps_to' hm]
  simp only [sum_const, nsmul_eq_mul, fullHistogram]

theorem fullHistogram_total :
    ∑ i ∈ range (S.card + 1), fullHistogram f S i = (2 : ℤ) ^ dim := by
  have h := fullHistogram_group f S (fun _ => 1)
  simp only [mul_one] at h
  rw [← h]
  simp [ZMod.card]

theorem fullHistogram_nonneg (i : ℕ) : 0 ≤ fullHistogram f S i := by
  unfold fullHistogram; positivity

theorem fullHistogram_one (hnz : ∀ t ∈ S, f t ≠ 0) :
    ∑ i ∈ range (S.card + 1), Kr S.card 1 i * fullHistogram f S i = 0 := by
  have h := macwilliams_one f S hnz
  rw [fullHistogram_group f S] at h
  simpa only [mul_comm] using h

theorem fullHistogram_moment (j : ℕ) :
    0 ≤ ∑ i ∈ range (S.card + 1), Kr S.card j i * fullHistogram f S i := by
  have h := macwilliams_nonneg f S j
  rw [fullHistogram_group f S] at h
  simpa only [mul_comm] using h

theorem fullHistogram_prefix (k : ℕ) :
    ∑ i ∈ range (S.card + 1), (if i ≤ k then (1 : ℤ) else 0) * fullHistogram f S i =
      ((univ.filter fun y : Fin dim → F2 => (suppY f S y).card ≤ k).card : ℤ) := by
  have h := fullHistogram_group f S (fun i => if i ≤ k then 1 else 0)
  rw [sum_boole] at h
  rw [h]
  refine sum_congr rfl fun i _ => ?_
  split_ifs <;> ring

end Histogram

/-- Row 0 is the lower bound on A0, then higher MacWilliams moments,
then prefixes k=0,...,n. The offset handles n=0 without special code-rank cases. -/
def domainOffset (n : ℕ) : ℕ := max 1 n

def domainUbC (n row i : ℕ) : ℤ :=
  if row = 0 then (if i = 0 then -1 else 0)
  else if row < domainOffset n then -Kr n (row + 1) i
  else if i ≤ row - domainOffset n then 1 else 0

def domainUbR (n : ℕ) (minZero : ℤ) (prefixBound : ℕ → ℤ) (row : ℕ) : ℤ :=
  if row = 0 then -minZero else if row < domainOffset n then 0
  else prefixBound (row - domainOffset n)

def domainEqC (n e i : ℕ) : ℤ := if e = 0 then 1 else Kr n 1 i

def domainEqR (dim e : ℕ) : ℤ := if e = 0 then (2 : ℤ) ^ dim else 0

/-- A checked full-domain Farkas certificate excludes a retained covector family.
Nonzero columns are required; distinctness and code dimension are absent. -/
theorem domain_macwilliams_excludes {dim terms : ℕ}
    (f : Fin terms → Fin dim → F2) (S : Finset (Fin terms))
    (minZero : ℤ) (prefixBound : ℕ → ℤ) (lam mu : ℕ → ℤ)
    (hnz : ∀ t ∈ S, f t ≠ 0)
    (hzero : minZero ≤ fullHistogram f S 0)
    (hprefix : ∀ k ≤ S.card,
      ((univ.filter fun y : Fin dim → F2 => (suppY f S y).card ≤ k).card : ℤ) ≤ prefixBound k)
    (hc : farkasOK (S.card + 1) (domainOffset S.card + S.card + 1) 2
      (domainUbC S.card) (domainUbR S.card minZero prefixBound)
      (domainEqC S.card) (domainEqR dim) lam mu = true) : False := by
  refine farkas_sound hc (fullHistogram f S)
    (fun i _ => fullHistogram_nonneg f S i) ?_ ?_
  · intro row hrow
    simp only [lsum_eq, domainUbC, domainUbR]
    split_ifs with h0 hr
    · have hsum : (∑ i ∈ range (S.card + 1), (if i = 0 then (-1 : ℤ) else 0) *
          fullHistogram f S i) = -fullHistogram f S 0 := by
        rw [sum_eq_single 0]
        · simp
        · intro i _ hi; simp [hi]
        · simp
      rw [hsum]
      exact neg_le_neg hzero
    · have h := fullHistogram_moment f S (row + 1)
      have hsum : (∑ i ∈ range (S.card + 1), -Kr S.card (row + 1) i * fullHistogram f S i) =
          -(∑ i ∈ range (S.card + 1), Kr S.card (row + 1) i * fullHistogram f S i) := by
        simp only [neg_mul, sum_neg_distrib]
      rw [hsum]
      exact neg_nonpos.2 h
    · rw [fullHistogram_prefix]
      exact hprefix _ (by omega)
  · intro e he
    simp only [lsum_eq, domainEqC, domainEqR]
    split_ifs with he0
    · simp only [one_mul]
      exact fullHistogram_total f S
    · exact fullHistogram_one f S hnz

/-- All moments, including the first, are inequalities. This version allows
zero columns and has only the total-weight equality. -/
def allMomentsUbC (n row i : ℕ) : ℤ :=
  if row = 0 then (if i = 0 then -1 else 0)
  else if row ≤ n then -Kr n row i
  else if i ≤ row - (n + 1) then 1 else 0

def allMomentsUbR (n : ℕ) (minZero : ℤ) (prefixBound : ℕ → ℤ) (row : ℕ) : ℤ :=
  if row = 0 then -minZero else if row ≤ n then 0
  else prefixBound (row - (n + 1))

/-- A full-domain certificate without a nonzero or distinctness premise. -/
theorem all_moments_macwilliams_excludes {dim terms : ℕ}
    (f : Fin terms → Fin dim → F2) (S : Finset (Fin terms))
    (minZero : ℤ) (prefixBound : ℕ → ℤ) (lam : ℕ → ℤ) (mu : ℤ)
    (hzero : minZero ≤ fullHistogram f S 0)
    (hprefix : ∀ k ≤ S.card,
      ((univ.filter fun y : Fin dim → F2 => (suppY f S y).card ≤ k).card : ℤ) ≤ prefixBound k)
    (hc : farkasOK (S.card + 1) (2 * S.card + 2) 1
      (allMomentsUbC S.card) (allMomentsUbR S.card minZero prefixBound)
      (fun _ _ => 1) (fun _ => (2 : ℤ) ^ dim) lam (fun _ => mu) = true) : False := by
  refine farkas_sound hc (fullHistogram f S)
    (fun i _ => fullHistogram_nonneg f S i) ?_ ?_
  · intro row hrow
    simp only [lsum_eq, allMomentsUbC, allMomentsUbR]
    split_ifs with h0 hr
    · have hsum : (∑ i ∈ range (S.card + 1), (if i = 0 then (-1 : ℤ) else 0) *
          fullHistogram f S i) = -fullHistogram f S 0 := by
        rw [sum_eq_single 0]
        · simp
        · intro i _ hi; simp [hi]
        · simp
      rw [hsum]
      exact neg_le_neg hzero
    · have h := fullHistogram_moment f S row
      simpa only [neg_mul, sum_neg_distrib] using neg_nonpos.2 h
    · rw [fullHistogram_prefix]
      exact hprefix _ (by omega)
  · intro e he
    simp only [lsum_eq, one_mul]
    exact fullHistogram_total f S

end Sl3Rank

#print axioms Sl3Rank.domain_macwilliams_excludes
#print axioms Sl3Rank.all_moments_macwilliams_excludes
