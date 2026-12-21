import sl3_F_2.semisimple_minimal12_point6_count_cover18.SemFrameNormalization
import sl3_F_2.semisimple_minimal12_six_completion_query18.Main
import sl3_F_2.semisimple_minimal12_exclusion18.SelectedNonzero

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12CompletionCover Sem12NineRemainderDomains
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

def canonicalPairBack : Fin 27 → Fin 27 := ![5,13,19,0,14,16,10,15,22,1,6,11,7,17,23,2,20,24,3,8,12,9,18,25,4,21,26]

def canonicalActiveBasis : Fin 27 → Fin 5 → ℕ := ![![2,8,16,32,1],![2,8,16,32,1],![2,8,16,32,1],![2,8,16,32,1],![2,8,16,32,1],![2,8,16,32,4],![2,8,16,32,4],![2,8,16,32,4],![2,8,16,32,4],![2,8,16,32,4],![2,8,16,32,5],![2,8,16,32,5],![2,8,16,32,5],![2,8,16,32,128],![2,8,16,32,128],![2,8,16,32,128],![2,8,16,32,129],![2,8,16,32,129],![2,8,16,32,129],![2,8,16,32,132],![2,8,16,32,132],![2,8,16,32,132],![2,8,16,32,133],![2,8,16,32,133],![2,8,16,32,133],![2,8,16,32,133],![2,8,16,32,133]]

def canonicalRemainderBasis : Fin 27 → Fin 5 → ℕ := ![![1,2,4,32,128],![1,2,4,16,128],![1,2,4,48,128],![1,4,8,32,128],![1,4,10,32,128],![1,4,8,16,128],![1,2,4,16,128],![1,4,10,16,128],![1,4,8,32,128],![1,4,8,48,128],![1,4,10,48,128],![1,2,4,16,128],![1,4,8,32,128],![1,4,8,16,128],![1,2,4,32,128],![1,4,10,48,128],![1,2,4,32,128],![1,4,10,16,128],![1,4,8,48,128],![1,4,8,16,128],![1,2,4,48,128],![1,4,10,32,128],![1,4,10,48,128],![1,4,10,16,128],![1,2,4,48,128],![1,4,8,48,128],![1,4,10,32,128]]

def canonicalProfile (i : Fin 40) (t : Fin 12) : ℕ := (representativeProfiles i t).val+1

def canonicalLayoutLeft (i : Fin 40) (a c : Fin 27) (t : Fin 12) : Fin 5 → ℕ :=
  if bitF (canonicalProfile i t) 2=1 then canonicalActiveBasis a else canonicalRemainderBasis c

def canonicalLayoutRight (i : Fin 40) (a c : Fin 27) (t : Fin 12) : Fin 5 → ℕ :=
  if bitF (canonicalProfile i t) 2=1 then canonicalActiveBasis c else canonicalRemainderBasis a

theorem canonical_pair_domains : ∀ p : Fin 27,
    (pairContexts 1 p).activeBasis5=List.ofFn (canonicalActiveBasis (canonicalPairBack p)) ∧
    (nineContexts 1 (pairContexts 1 p).domain).basis5=
      List.ofFn (canonicalRemainderBasis (canonicalPairBack p)) := by decide +kernel

theorem canonical_context_unique : ∀ j : Fin 28,(semContexts j).x=64 → j=1 := by decide +kernel

theorem spanL_ofFn (b : Fin 5 → ℕ) :
    spanL 8 (List.ofFn b)=Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (b j)) := by
  unfold spanL
  congr 1
  ext v
  simp only [Set.mem_setOf_eq,List.mem_ofFn,Set.mem_range]
  constructor
  · rintro ⟨r,⟨j,rfl⟩,rfl⟩
    exact ⟨j,rfl⟩
  · rintro ⟨j,rfl⟩
    exact ⟨b j,⟨j,rfl⟩,rfl⟩

theorem canonical_original_coefficient_equations {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (i : Fin 40)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF (canonicalProfile i t) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0) :
    ∀ h j k,∑ t,vec 4 (canonicalProfile i t) h*(D.a (e t) j*D.c (e t) k)=
      Sem12SlotMinors.restrictionTarget Sem12SlotMinors.canonicalW h j k := by
  classical
  have hsel := canonical_selected_eq_image D e (representativeProfiles i) hq hout
  have hm (t : Fin 12) : e t∈selected D 64 := by rw [hsel];exact Finset.mem_image.2 ⟨t,mem_univ _,rfl⟩
  let f : Fin 12 → selected D 64 := fun t => ⟨e t,hm t⟩
  have hfi : Function.Injective f := by
    intro a b hab
    exact e.injective (congrArg Subtype.val hab)
  have hfs : Function.Surjective f := by
    intro j
    have hj : (j : Fin r)∈Finset.image e univ := by
      simpa only [hsel] using j.property
    obtain ⟨t,ht,het⟩ := Finset.mem_image.1 hj
    exact ⟨t,Subtype.ext het⟩
  let ef : Fin 12 ≃ selected D 64 := Equiv.ofBijective f ⟨hfi,hfs⟩
  have ho (j : Fin r) (hj : j∉selected D 64) : ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0 := by
    apply hout j
    rintro ⟨t,rfl⟩
    exact hj (hm t)
  have hh := Sem12SlotMinors.original_selected_full_restriction_equations D hD
    Sem12SlotMinors.canonicalW (selected D 64) ef ho
  have hef (t : Fin 12) : (ef t : Fin r)=e t := rfl
  intro h j k
  simpa only [hef,hq,vec] using hh h j k

/-- Every actual canonical representative has the exact literal full-factor
five-space layouts for some separate coupled source choices. No full lift or
original slot is replaced by an affine matrix solution. -/
theorem canonical_original_factor_domains {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (i : Fin 40)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF (canonicalProfile i t) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0) :
    ∃ a c : Fin 27,
      (∀ t,D.a (e t)∈Submodule.span F2 (Set.range fun j : Fin 5 =>
        vec 8 (canonicalLayoutLeft i a c t j))) ∧
      (∀ t,D.c (e t)∈Submodule.span F2 (Set.range fun j : Fin 5 =>
        vec 8 (canonicalLayoutRight i a c t j))) ∧
      (∀ t,D.a (e t)≠0 ∧ D.b (e t)≠0 ∧ D.c (e t)≠0) := by
  have hl := canonical_profiles_live12 D e (representativeProfiles i) hq hout
  have hk := canonical_representative_own_six D e i hq hout
  obtain ⟨j,hj,a,c,hAa,hCc,hAr,hCr,hAn,hCn,hAv,hCv⟩ :=
    actual_sem_point6_both_original_coupled_full_domain_cover hr D hD 64 (by decide +kernel)
      (by decide +kernel) hl hk
  have hj1 := canonical_context_unique j hj
  subst j
  have ha := canonical_pair_domains a
  have hc := canonical_pair_domains c
  have hsel := canonical_selected_eq_image D e (representativeProfiles i) hq hout
  have hm (t : Fin 12) : e t∈selected D 64 := by rw [hsel];exact Finset.mem_image.2 ⟨t,mem_univ _,rfl⟩
  have heval (t : Fin 12) : D.b (e t) ⬝ᵥ vec 8 64=bitF (canonicalProfile i t) 2 := hq t 2
  refine ⟨canonicalPairBack a,canonicalPairBack c,?_,?_,?_⟩
  · intro t
    by_cases ht : bitF (canonicalProfile i t) 2=1
    · have hp : e t∈pointActive D 64 := Finset.mem_filter.2 ⟨mem_univ _,(heval t).trans ht⟩
      have hh := hAa ⟨e t,hp⟩
      rw [ha.1,spanL_ofFn] at hh
      simpa only [canonicalLayoutLeft,if_pos ht] using hh
    · have hp : e t∉pointActive D 64 := fun hh => ht ((heval t).symm.trans (Finset.mem_filter.1 hh).2)
      have hh : D.a (e t)∈spanL 8 (nineContexts 1 (pairContexts 1 c).domain).basis5 := by
        rw [← hAr]
        exact Submodule.subset_span ⟨⟨e t,Finset.mem_sdiff.2 ⟨hm t,hp⟩⟩,rfl⟩
      rw [hc.2,spanL_ofFn] at hh
      simpa only [canonicalLayoutLeft,if_neg ht] using hh
  · intro t
    by_cases ht : bitF (canonicalProfile i t) 2=1
    · have hp : e t∈pointActive D 64 := Finset.mem_filter.2 ⟨mem_univ _,(heval t).trans ht⟩
      have hh := hCc ⟨e t,hp⟩
      rw [hc.1,spanL_ofFn] at hh
      simpa only [canonicalLayoutRight,if_pos ht] using hh
    · have hp : e t∉pointActive D 64 := fun hh => ht ((heval t).symm.trans (Finset.mem_filter.1 hh).2)
      have hh : D.c (e t)∈spanL 8 (nineContexts 1 (pairContexts 1 a).domain).basis5 := by
        rw [← hCr]
        exact Submodule.subset_span ⟨⟨e t,Finset.mem_sdiff.2 ⟨hm t,hp⟩⟩,rfl⟩
      rw [ha.2,spanL_ofFn] at hh
      simpa only [canonicalLayoutRight,if_neg ht] using hh
  · intro t
    exact actual_live12_original_selected_full_factors_ne_zero D hD 64 (by decide +kernel) hl (e t) (hm t)

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_pair_domains
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_context_unique
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.spanL_ofFn
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_original_coefficient_equations
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_original_factor_domains
