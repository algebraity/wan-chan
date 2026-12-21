import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.OriginalSlots

namespace Sl3Rank.Sl3.Sem12SevenEightSlots
open Matrix Finset Bits BinaryMinor CodeTightDomains
set_option maxHeartbeats 4000000

def slotEquiv : (Fin 12 × Fin 7 × Fin 7) ≃ Fin 588 :=
  (Equiv.prodCongr (Equiv.refl _) finProdFinEquiv).trans finProdFinEquiv

theorem slotEquiv_apply (t : Fin 12) (i j : Fin 7) :
    slotEquiv (t,i,j)=slotIndex t i j := by
  apply Fin.ext
  change (j.val+7*i.val)+49*t.val=49*t.val+7*i.val+j.val
  omega

def coefficientValue (q : Fin 12 → Fin 4 → F2)
    (U V : Fin 12 → Fin 7 → Fin 8 → F2)
    (h : Fin 4) (i k : Fin 8) (p : Fin 588) : F2 :=
  let z := slotEquiv.symm p
  q z.1 h*(U z.1 z.2.1 i*V z.1 z.2.2 k)

/-- Every source equation is derived from the original full factors and
their displayed seven-coordinate expansions, including all zero factors. -/
theorem original_full_factor_coefficient_row
    (q : Fin 12 → Fin 4 → F2) (af cf : Fin 12 → Fin 8 → F2)
    (T : Tensor3 (Fin 4) (Fin 8) (Fin 8))
    (hT : ∀ h i k,∑ t,q t h*(af t i*cf t k)=T h i k)
    (U V : Fin 12 → Fin 7 → Fin 8 → F2) (a c : Fin 12 → Fin 7 → F2)
    (ha : ∀ t,∑ j,a t j • U t j=af t) (hc : ∀ t,∑ j,c t j • V t j=cf t)
    (h : Fin 4) (i k : Fin 8) (row rhs : ℕ)
    (hrow : ∀ p : Fin 588,bitF row p.val=coefficientValue q U V h i k p)
    (hrhs : bitF rhs 0=T h i k) : rowEquation (originalProducts a c) row rhs := by
  unfold rowEquation
  rw [hrhs,← hT h i k]
  change (∑ p : Fin 588,bitF row p.val*originalProducts a c p)=
    ∑ t : Fin 12,q t h*(af t i*cf t k)
  simp_rw [hrow]
  calc
    (∑ p : Fin 588,coefficientValue q U V h i k p*originalProducts a c p)=
        ∑ z : Fin 12 × Fin 7 × Fin 7,
          coefficientValue q U V h i k (slotEquiv z)*originalProducts a c (slotEquiv z) :=
      (Fintype.sum_equiv slotEquiv _ _ (fun _ => rfl)).symm
    _=∑ t : Fin 12,∑ j : Fin 7,∑ l : Fin 7,
        (q t h*(U t j i*V t l k))*(a t j*c t l) := by
      simp only [Fintype.sum_prod_type,coefficientValue,Equiv.symm_apply_apply,
        slotEquiv_apply,originalProducts_slotIndex]
    _=∑ t : Fin 12,q t h*(af t i*cf t k) := by
      apply Finset.sum_congr rfl
      intro t ht
      rw [← ha t,← hc t]
      simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Finset.sum_mul,Finset.mul_sum]
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro j hj
      apply Finset.sum_congr rfl
      intro l hl
      ring

def FullRowsGood (q : Fin 12 → Fin 4 → F2)
    (U V : Fin 12 → Fin 7 → Fin 8 → F2)
    (T : Tensor3 (Fin 4) (Fin 8) (Fin 8)) (rows rhs : List ℕ) : Prop :=
  rows.length=256 ∧ rhs.length=256 ∧ ∀ h : Fin 4,∀ i k : Fin 8,
    (∀ p : Fin 588,bitF (rows.getD (64*h.val+8*i.val+k.val) 0) p.val=
      coefficientValue q U V h i k p) ∧
    bitF (rhs.getD (64*h.val+8*i.val+k.val) 0) 0=T h i k

instance (q : Fin 12 → Fin 4 → F2) (U V : Fin 12 → Fin 7 → Fin 8 → F2)
    (T : Tensor3 (Fin 4) (Fin 8) (Fin 8)) (rows rhs : List ℕ) :
    Decidable (FullRowsGood q U V T rows rhs) := by
  unfold FullRowsGood
  infer_instance

theorem original_full_factors_source_holds
    (q : Fin 12 → Fin 4 → F2) (af cf : Fin 12 → Fin 8 → F2)
    (T : Tensor3 (Fin 4) (Fin 8) (Fin 8))
    (hT : ∀ h i k,∑ t,q t h*(af t i*cf t k)=T h i k)
    (U V : Fin 12 → Fin 7 → Fin 8 → F2) (a c : Fin 12 → Fin 7 → F2)
    (ha : ∀ t,∑ j,a t j • U t j=af t) (hc : ∀ t,∑ j,c t j • V t j=cf t)
    (rows rhs : List ℕ) (hg : FullRowsGood q U V T rows rhs) :
    SourceHolds (originalProducts a c) rows rhs := by
  intro n hn
  rw [hg.1] at hn
  let h : Fin 4 := ⟨n/64,by omega⟩
  let i : Fin 8 := ⟨(n%64)/8,by omega⟩
  let k : Fin 8 := ⟨n%8,by omega⟩
  have hi : 64*h.val+8*i.val+k.val=n := by dsimp [h,i,k];omega
  apply original_full_factor_coefficient_row q af cf T hT U V a c ha hc h i k
  · simpa only [hi] using (hg.2.2 h i k).1
  · simpa only [hi] using (hg.2.2 h i k).2

end Sl3Rank.Sl3.Sem12SevenEightSlots
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.slotEquiv_apply
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.original_full_factor_coefficient_row
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.original_full_factors_source_holds
