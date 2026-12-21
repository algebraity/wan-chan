import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeData
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LiteralCollectionMain
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.EmbeddingRestriction

namespace Sl3Rank.Sl3.Sem12SevenEightLineModes
open Matrix Finset Bits Sem12ProfileCounts Sem12SevenEightProfiles
  Sem12SevenEightBaseDomains Sem12SevenEightSlots Sem12SevenEightSlots.LiteralFamily

abbrev FullLineMetadataMatches (k : Fin 15) (na nc : Fin 5670)
    (m : FullDomainMetadata) : Prop :=
  (∀ t,m.profiles t=(representativeProfiles14 (remainingProfile k) t).val+1) ∧
  (∀ t j,m.left t j=lineBasisRows (modeDomainId na t) j) ∧
  (∀ t j,m.right t j=lineBasisRows (modeDomainId nc t) j)

/-- The full certificate uses the unchanged original selected factors and
all256 actual tensor coefficients; matching its displayed full bases is explicit. -/
theorem original_matching_line_certificate_impossible (c : Certificate)
    (k : Fin 15) (na nc : Fin 5670) (hmatch : FullLineMetadataMatches k na nc c.metadata)
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r)
    (hq : ∀ t h,D.b (e t) ⬝ᵥSem12SlotMinors.canonicalW h=
      bitF ((representativeProfiles14 (remainingProfile k) t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥSem12SlotMinors.canonicalW h=0)
    (hA : ∀ t,D.a (e t)∈lineFullSpan (modeDomainId na t))
    (hC : ∀ t,D.c (e t)∈lineFullSpan (modeDomainId nc t)) : False := by
  apply c.impossible (fun t=>D.a (e t)) (fun t=>D.c (e t))
  · intro h i j
    have hs : (∑ t : Fin 12,vec 4 (c.metadata.profiles t) h*(D.a (e t) i*D.c (e t) j))=
        ∑ t : Fin 12,(D.b (e t) ⬝ᵥFirstLinear.canonicalW h)*(D.a (e t) i*D.c (e t) j) := by
      apply Finset.sum_congr rfl
      intro t _
      rw [hmatch.1 t]
      have hp : vec 4 ((representativeProfiles14 (remainingProfile k) t).val+1) h=
          D.b (e t) ⬝ᵥFirstLinear.canonicalW h := by
        rw [base_linear_literal_radical_rows]
        exact (hq t h).symm
      rw [hp]
    rw [hs]
    apply original_embedding_full_restriction_equations D hD e FirstLinear.canonicalW ?_ h i j
    intro t ht a
    rw [base_linear_literal_radical_rows]
    exact hout t ht a
  · intro t
    have he : (fun a : Fin 7=>vec 8 (c.metadata.left t a))=
        fun a : Fin 7=>vec 8 (lineBasisRows (modeDomainId na t) a) := by
      funext a
      rw [hmatch.2.1 t a]
    rw [he]
    exact hA t
  · intro t
    have he : (fun a : Fin 7=>vec 8 (c.metadata.right t a))=
        fun a : Fin 7=>vec 8 (lineBasisRows (modeDomainId nc t) a) := by
      funext a
      rw [hmatch.2.2 t a]
    rw [he]
    exact hC t

end Sl3Rank.Sl3.Sem12SevenEightLineModes
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.original_matching_line_certificate_impossible
