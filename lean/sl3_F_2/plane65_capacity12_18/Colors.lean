import sl3_F_2.plane65_capacity12_18.Support
import sl3_F_2.plane65_radical_defect19.Binary

namespace Sl3Rank
open Finset Matrix
set_option maxHeartbeats 800000

noncomputable def binaryActive {r : ℕ} (f : Fin r → Fin 2 → F2) (i : Fin 3) : Finset (Fin r) :=
  univ.filter fun t => binaryPointEval (f t) i=1
noncomputable def binaryZero {r : ℕ} (f : Fin r → Fin 2 → F2) : Finset (Fin r) :=
  univ.filter fun t => f t=0
noncomputable def binaryLive {r : ℕ} (f : Fin r → Fin 2 → F2) : ℕ :=
  (univ.filter fun t => f t≠0).card
noncomputable def binaryWeight {r : ℕ} (f : Fin r → Fin 2 → F2) (i : Fin 3) : ℕ :=
  (binaryActive f i).card

theorem binaryZero_card {r : ℕ} (f : Fin r → Fin 2 → F2) :
    (binaryZero f).card+binaryLive f=r := by
  classical
  simpa only [binaryZero,binaryLive,card_univ,Fintype.card_fin] using
    card_filter_add_card_filter_not (s:=univ) (fun t : Fin r => f t=0)

theorem binary_two_active_union {r : ℕ} (f : Fin r → Fin 2 → F2) (i j : Fin 3) (hne : i≠j) :
    binaryActive f i∪binaryActive f j=univ\binaryZero f := by
  classical
  ext t
  simp only [binaryActive,binaryZero,mem_union,mem_filter,mem_univ,true_and,mem_sdiff,not_and,not_not]
  exact (by decide +kernel : ∀ (u : Fin 2 → F2) (i j : Fin 3),i≠j →
    (binaryPointEval u i=1 ∨ binaryPointEval u j=1 ↔ u≠0)) (f t) i j hne

theorem binary_weight_sum {r : ℕ} (f : Fin r → Fin 2 → F2) :
    binaryWeight f 0+binaryWeight f 1+binaryWeight f 2=2*binaryLive f := by
  classical
  simp only [binaryWeight,binaryActive,binaryLive,card_filter]
  rw [← sum_add_distrib,← sum_add_distrib,mul_sum]
  apply sum_congr rfl
  intro t _
  exact (by decide +kernel : ∀ u : Fin 2 → F2,
    (if binaryPointEval u 0=1 then 1 else 0)+(if binaryPointEval u 1=1 then 1 else 0)+
    (if binaryPointEval u 2=1 then 1 else 0)=2*(if u≠0 then 1 else 0)) (f t)

theorem binary_eleven_two_sevens {r : ℕ} (f : Fin r → Fin 2 → F2)
    (hL : binaryLive f=11) (hf : ∀ i,6≤binaryWeight f i)
    (hno : ∀ i,binaryWeight f i≠6) :
    ∃ i j : Fin 3,i≠j ∧ binaryWeight f i=7 ∧ binaryWeight f j=7 := by
  have hsum := binary_weight_sum f
  have h0 := hf 0;have h1 := hf 1;have h2 := hf 2
  have hn0 := hno 0;have hn1 := hno 1;have hn2 := hno 2
  by_cases e0 : binaryWeight f 0=7
  · by_cases e1 : binaryWeight f 1=7
    · exact ⟨0,1,by decide,e0,e1⟩
    · exact ⟨0,2,by decide,e0,by omega⟩
  · exact ⟨1,2,by decide,by omega,by omega⟩

/-- An eleven-live family with two seven supports forces both opposite
families to be eleven-live and all their zero sets to have size seven. -/
theorem binary_near_eleven_opposites (a b c : Fin 18 → Fin 2 → F2)
    (hA : binaryLive a=11) (hB : 11≤binaryLive b) (hC : 11≤binaryLive c)
    (hf : ∀ i,6≤binaryWeight a i) (hno : ∀ i,binaryWeight a i≠6)
    (hn : ∀ i,binaryWeight a i=7 →
      binaryActive a i⊆binaryZero b ∨ binaryActive a i⊆binaryZero c) :
    binaryLive b=11 ∧ binaryLive c=11 ∧
      Disjoint (binaryZero a) (binaryZero b) ∧ Disjoint (binaryZero a) (binaryZero c) := by
  obtain ⟨i,j,hij,hi,hj⟩ := binary_eleven_two_sevens a hA hf hno
  have hza := binaryZero_card a
  have hzb := binaryZero_card b
  have hzc := binaryZero_card c
  have hza7 : (binaryZero a).card=7 := by omega
  have hpair := binary_two_active_union a i j hij
  have hu : (binaryActive a i∪binaryActive a j).card=11 := by
    rw [hpair,card_sdiff_of_subset (subset_univ _),card_univ,Fintype.card_fin,hza7]
  have hsize : binaryLive b=11 ∧ binaryLive c=11 := by
    rcases hn i hi with hiB | hiC <;> rcases hn j hj with hjB | hjC
    · have h := card_le_card (union_subset hiB hjB);omega
    · have h1 := card_le_card hiB;have h2 := card_le_card hjC
      change binaryWeight a i≤_ at h1
      change binaryWeight a j≤_ at h2
      omega
    · have h1 := card_le_card hjB;have h2 := card_le_card hiC
      change binaryWeight a j≤_ at h1
      change binaryWeight a i≤_ at h2
      omega
    · have h := card_le_card (union_subset hiC hjC);omega
  obtain ⟨hab,hac⟩ := near_two_support_separation (binaryZero a) (binaryZero b) (binaryZero c)
    (binaryActive a i) (binaryActive a j) hza7 (by omega) (by omega) hi hj hpair (hn i hi) (hn j hj)
  exact ⟨hsize.1,hsize.2,hab,hac⟩

/-- The 7,7,8 profile is impossible when all families are at least eleven-live
and at most one of the opposite families contains a tight direction. -/
theorem binary_no_tight_eleven_impossible (a b c : Fin 18 → Fin 2 → F2)
    (hA : binaryLive a=11) (hB : 11≤binaryLive b) (hC : 11≤binaryLive c)
    (hfA : ∀ i,6≤binaryWeight a i) (hfB : ∀ i,6≤binaryWeight b i)
    (hfC : ∀ i,6≤binaryWeight c i)
    (hnoA : ∀ i,binaryWeight a i≠6)
    (hnoBC : (∀ i,binaryWeight b i≠6) ∨ (∀ i,binaryWeight c i≠6))
    (hnA : ∀ i,binaryWeight a i=7 → binaryActive a i⊆binaryZero b ∨ binaryActive a i⊆binaryZero c)
    (hnB : ∀ i,binaryWeight b i=7 → binaryActive b i⊆binaryZero a ∨ binaryActive b i⊆binaryZero c)
    (hnC : ∀ i,binaryWeight c i=7 → binaryActive c i⊆binaryZero a ∨ binaryActive c i⊆binaryZero b) : False := by
  obtain ⟨hb,hc,hab,hac⟩ := binary_near_eleven_opposites a b c hA hB hC hfA hnoA hnA
  have hza := binaryZero_card a
  have hzb := binaryZero_card b
  have hzc := binaryZero_card c
  have hbc : Disjoint (binaryZero b) (binaryZero c) := by
    rcases hnoBC with hnoB | hnoC
    · exact (binary_near_eleven_opposites b a c hb (by omega) hC hfB hnoB hnB).2.2.2
    · exact (binary_near_eleven_opposites c a b hc (by omega) hB hfC hnoC hnC).2.2.2.symm
  exact three_disjoint_sevens_impossible (binaryZero a) (binaryZero b) (binaryZero c)
    (by omega) (by omega) (by omega) hab hac hbc

end Sl3Rank
#print axioms Sl3Rank.binary_no_tight_eleven_impossible
