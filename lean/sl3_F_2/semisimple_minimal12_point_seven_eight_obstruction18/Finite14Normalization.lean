import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.CountCandidates
import sl3_F_2.semisimple_minimal12_point6_count_cover18.ProfileNormalization

namespace Sl3Rank.Sl3.Sem12SevenEightProfiles
open Matrix Finset Bits Sem12ProfileCounts
open Sl3Rank.Sem12SevenEightArithmetic
set_option maxHeartbeats 160000000
set_option maxRecDepth 200000

def normalizationAction96 : Fin 96 → Fin 12 := ![0,0,2,0,0,2,0,0,9,9,11,6,4,4,6,4,4,0,0,0,7,6,2,1,0,1,7,5,2,1,3,4,2,0,7,3,6,1,5,2,4,1,5,3,3,9,10,11,8,0,9,0,0,5,2,11,2,2,5,5,7,9,5,11,7,4,4,10,8,8,6,6,3,10,6,1,4,4,8,4,1,1,10,3,8,1,1,1,7,1,3,1,3,5,3,1]

def normalizationRepresentative96 : Fin 96 → Fin 14 := ![0,1,0,2,3,2,4,5,0,1,0,0,1,0,2,3,2,6,7,8,6,8,7,2,9,8,8,7,8,6,7,8,6,10,7,8,10,7,8,10,10,3,6,6,2,8,8,8,8,11,11,12,13,9,11,11,12,13,10,1,10,10,0,10,0,4,5,0,1,0,11,12,10,11,13,9,11,12,11,13,1,10,10,0,10,0,12,5,11,11,13,4,12,11,11,13]

def representativeCounts14 : Fin 14 → Fin 15 → ℕ := ![![0,1,0,2,0,1,0,0,1,1,2,2,1,1,0],![0,1,0,2,1,1,0,0,0,1,2,2,1,1,0],![0,1,1,1,1,1,0,1,0,1,1,1,1,2,0],![0,1,1,1,1,2,0,0,0,1,1,1,1,2,0],![0,2,0,1,1,1,1,0,0,0,2,1,1,1,1],![0,2,0,2,2,0,0,0,0,0,2,2,2,0,0],![1,1,0,0,1,1,0,1,0,0,1,1,2,2,1],![1,1,0,0,2,2,1,1,0,0,1,1,1,1,0],![1,1,0,1,0,1,0,1,0,1,1,1,1,2,1],![1,1,0,1,1,1,1,0,0,0,2,1,1,1,1],![1,1,0,2,0,1,0,0,0,1,2,2,1,1,0],![1,2,0,0,1,1,1,0,0,0,2,1,1,1,1],![1,2,0,1,1,0,1,0,0,0,2,1,1,1,1],![1,2,0,1,1,1,0,0,0,0,2,1,1,1,1]]

def representativeProfiles14 : Fin 14 → Fin 12 → Fin 15 := ![![1,3,3,5,8,9,10,10,11,11,12,13],![1,3,3,4,5,9,10,10,11,11,12,13],![1,2,3,4,5,7,9,10,11,12,13,13],![1,2,3,4,5,5,9,10,11,12,13,13],![1,1,3,4,5,6,10,10,11,12,13,14],![1,1,3,3,4,4,10,10,11,11,12,12],![0,1,4,5,7,10,11,12,12,13,13,14],![0,1,4,4,5,5,6,7,10,11,12,13],![0,1,3,5,7,9,10,11,12,13,13,14],![0,1,3,4,5,6,10,10,11,12,13,14],![0,1,3,3,5,9,10,10,11,11,12,13],![0,1,1,4,5,6,10,10,11,12,13,14],![0,1,1,3,4,6,10,10,11,12,13,14],![0,1,1,3,4,5,10,10,11,12,13,14]]

theorem normalization_count_witnesses96 : ∀ i : Fin 96,∀ j : Fin 15,
    candidateCounts i (profileActionInv (normalizationAction96 i) j)=
      representativeCounts14 (normalizationRepresentative96 i) j := by decide +kernel

theorem representative14_multiplicities : ∀ i : Fin 14,∀ j : Fin 15,
    representativeCounts14 i j=multiplicity (representativeProfiles14 i) j := by decide +kernel

theorem finite_profile14_normalization (q : Fin 12 → Fin 15)
    (hq : IsCountCandidate (multiplicity q)) :
    ∃ (a : Fin 12) (i : Fin 14) (σ : Equiv.Perm (Fin 12)),
      ∀ t,profileAction a (q (σ t))=representativeProfiles14 i t := by
  obtain ⟨j,hj⟩:= (countCandidate_spec (multiplicity q)).mp hq
  have hm (k : Fin 15) :
      multiplicity (fun t => profileAction (normalizationAction96 j) (q t)) k=
        multiplicity (representativeProfiles14 (normalizationRepresentative96 j)) k := by
    rw [multiplicity_profile_action,hj]
    exact (normalization_count_witnesses96 j k).trans
      (representative14_multiplicities (normalizationRepresentative96 j) k)
  obtain ⟨σ,hσ⟩:=exists_profile_permutation _ _ hm
  exact ⟨normalizationAction96 j,normalizationRepresentative96 j,σ,hσ⟩

end Sl3Rank.Sl3.Sem12SevenEightProfiles
#print axioms Sl3Rank.Sl3.Sem12SevenEightProfiles.normalization_count_witnesses96
#print axioms Sl3Rank.Sl3.Sem12SevenEightProfiles.representative14_multiplicities
#print axioms Sl3Rank.Sl3.Sem12SevenEightProfiles.finite_profile14_normalization
