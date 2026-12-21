import sl3_F_2.semisimple_minimal12_point6_count_cover18.PhysicalProfileNormalization
import sl3_F_2.semisimple_minimal12_exclusion18.Extraction

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits Sem12Actual
set_option maxHeartbeats 16000000
set_option maxRecDepth 200000

theorem canonical_basis_radical : ∀ h : Fin 4,
    (tau.contract1 (vec 8 64))*ᵥ Sem12SlotMinors.canonicalW h=0 := by decide +kernel

theorem canonical_kernel_codes : ∀ a : Fin 256,
    (tau.contract1 (vec 8 64))*ᵥ vec 8 a.val=0 →
      ∃ z : Fin 16,vec 8 a.val=canonicalPoint z.val := by decide +kernel

theorem canonical_radical_cover (v : Fin 8 → F2) (hv : v∈radical tau (vec 8 64)) :
    ∃ z : Fin 16,v=canonicalPoint z.val := by
  obtain ⟨a,ha,hav⟩ := exists_vec 8 v
  have hlt : a<256 := by simpa using ha
  have hk : (tau.contract1 (vec 8 64))*ᵥ vec 8 a=0 := by
    rw [hav]
    exact mem_radical.1 hv
  obtain ⟨z,hz⟩ := canonical_kernel_codes ⟨a,hlt⟩ hk
  exact ⟨z,hav.symm.trans hz⟩

theorem canonical_basis_mem_radical (h : Fin 4) :
    Sem12SlotMinors.canonicalW h∈radical tau (vec 8 64) :=
  mem_radical.2 (canonical_basis_radical h)

theorem nonzero_type_vec (q : Fin 15) : vec 4 (q.val+1)≠0 :=
  vec_ne_zero (by have hh:=q.isLt;omega) (by omega)

/-- The embedded twelve profiles are exactly the original full middle
support on the actual canonical SEM radical, rather than a new selection. -/
theorem canonical_selected_eq_image {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0) :
    selected D 64=univ.image e := by
  classical
  ext j
  simp only [selected,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_image]
  constructor
  · intro hj
    have hr : j∈Set.range e := by
      by_contra hn
      apply hj
      intro v hv
      obtain ⟨z,rfl⟩ := canonical_radical_cover v hv
      rw [canonicalPoint,dotProduct_sum]
      simp only [dotProduct_smul,smul_eq_mul,hout j hn,mul_zero,Finset.sum_const_zero]
    obtain ⟨t,rfl⟩ := hr
    exact ⟨t,rfl⟩
  · rintro ⟨t,rfl⟩ hall
    apply nonzero_type_vec (q t)
    funext h
    exact (hq t h).symm.trans (hall _ (canonical_basis_mem_radical h))

theorem canonical_profiles_live12 {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0) :
    subspaceLive D.b (radical tau (vec 8 64))=12 := by
  classical
  change (selected D 64).card=12
  rw [canonical_selected_eq_image D e q hq hout,
    Finset.card_image_iff.2 (fun _ _ _ _ h => e.injective h)]
  simp

/-- An actual twelve-live canonical family supplies an embedding of exactly
its original selected slots, with full outside annihilation retained. -/
theorem canonical_live12_selected_embedding {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r)
    (hl : subspaceLive D.b (radical tau (vec 8 64))=12) :
    ∃ e : Fin 12 ↪ Fin r,
      (∀ t,(fun h => D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h)≠0) ∧
      ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0 := by
  classical
  let J := selected D 64
  have hc : J.card=12 := hl
  let f : Fin 12 ≃ J := (Equiv.cast (congrArg Fin hc.symm)).trans J.equivFin.symm
  let e : Fin 12 ↪ Fin r :=
    ⟨fun t => (f t : Fin r),Subtype.val_injective.comp f.injective⟩
  have hrange (j : Fin r) : j∈Set.range e ↔ j∈J := by
    constructor
    · rintro ⟨t,rfl⟩
      exact (f t).property
    · intro hj
      exact ⟨f.symm ⟨j,hj⟩,by simp [e]⟩
  refine ⟨e,?_,?_⟩
  · intro t hz
    have hn := (Finset.mem_filter.1 (f t).property).2
    apply hn
    intro v hv
    obtain ⟨z,rfl⟩ := canonical_radical_cover v hv
    rw [canonicalPoint,dotProduct_sum]
    have heval (h : Fin 4) : D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=0 :=
      congrFun hz h
    simp only [dotProduct_smul,smul_eq_mul]
    change ∑ h : Fin 4,vec 4 z.val h*(D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h)=0
    simp only [heval,mul_zero,Finset.sum_const_zero]
  · intro j hj h
    have hnot : j∉J := fun hm => hj ((hrange j).2 hm)
    have hz : ∀ v∈radical tau (vec 8 64),D.b j ⬝ᵥ v=0 := by
      simpa only [J,selected,Finset.mem_filter,Finset.mem_univ,true_and,not_not] using hnot
    exact hz _ (canonical_basis_mem_radical h)

theorem representative_own_six : ∀ i : Fin 40,
    countWeight (multiplicity (representativeProfiles i)) 4=6 := by decide +kernel

theorem canonical_representative_own_six {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r) (i : Fin 40)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=
      bitF ((representativeProfiles i t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0) :
    D.wt2 (vec 8 64)=6 := by
  have he : canonicalPoint 4=vec 8 64 := canonical_point_eq ⟨4,by decide⟩
  rw [← he,original_point_weight_eq_histogram D e Sem12SlotMinors.canonicalW
    (representativeProfiles i) hq hout 4 (canonicalPoint 4) rfl,representative_own_six]

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_basis_radical
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_kernel_codes
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_radical_cover
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_basis_mem_radical
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.nonzero_type_vec
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_selected_eq_image
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_profiles_live12
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_live12_selected_embedding
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.representative_own_six
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_representative_own_six
