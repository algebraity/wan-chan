import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseLiveCapacity
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.EmbeddingRestriction
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.FirstLinear
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LinearCase11_6_B
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LinearCase11_9_B
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LinearCase11_22_B
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LinearCase11_25_B
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LinearCase13_5_B
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LinearCase13_10_B
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LinearCase13_21_B
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LinearCase13_26_B

namespace Sl3Rank.Sl3.Sem12SevenEightBaseDomains
open Matrix Finset Bits Sem12ProfileCounts Sem12SevenEightProfiles Sem12SevenEightPointDomains Sem12SevenEightSlots
set_option maxHeartbeats 16000000
set_option maxRecDepth 200000

abbrev BaseLinearMatches (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length))
    (T : OriginalLinearTarget) : Prop :=
  (∀ t,T.profiles t=(representativeProfiles14 i t).val+1) ∧
  (∀ t j,T.left t j=basisRows (contextId i ch true t) j) ∧
  (∀ t j,T.right t j=basisRows (contextId i ch false t) j)

theorem base_linear_literal_radical_rows : FirstLinear.canonicalW=Sem12SlotMinors.canonicalW := by
  decide +kernel

theorem original_matching_base_linear_target_impossible
    (T : OriginalLinearTarget) (hGood : T.good)
    (hTarget : ∀ h i k,literalTarget256 T.target h i k=
      restrictionTarget FirstLinear.canonicalW h i k)
    (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length))
    (hMatch : BaseLinearMatches i ch T)
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r)
    (hq : ∀ t h,D.b (e t) ⬝ᵥSem12SlotMinors.canonicalW h=
      bitF ((representativeProfiles14 i t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥSem12SlotMinors.canonicalW h=0)
    (hm : ∀ t,D.a (e t)∈fullBaseSpan i ch true t ∧ D.c (e t)∈fullBaseSpan i ch false t) : False := by
  apply T.ordinary_impossible hGood (fun t=>D.a (e t)) (fun t=>D.c (e t))
  · intro h j k
    rw [hTarget]
    have hs : (∑ t : Fin 12,vec 4 (T.profiles t) h*(D.a (e t) j*D.c (e t) k))=
        ∑ t : Fin 12,(D.b (e t) ⬝ᵥFirstLinear.canonicalW h)*(D.a (e t) j*D.c (e t) k) := by
      apply Finset.sum_congr rfl
      intro t _
      rw [hMatch.1 t]
      have hp : vec 4 ((representativeProfiles14 i t).val+1) h=
          D.b (e t) ⬝ᵥFirstLinear.canonicalW h := by
        rw [base_linear_literal_radical_rows]
        exact (hq t h).symm
      rw [hp]
    rw [hs]
    apply original_embedding_full_restriction_equations D hD e FirstLinear.canonicalW ?_ h j k
    intro t ht a
    rw [base_linear_literal_radical_rows]
    exact hout t ht a
  · intro t
    have he : (fun j : Fin 7=>vec 8 (T.left t j))=
        fun j : Fin 7=>vec 8 (basisRows (contextId i ch true t) j) := by
      funext j
      rw [hMatch.2.1 t j]
    rw [he]
    exact (hm t).1
  · intro t
    have he : (fun j : Fin 7=>vec 8 (T.right t j))=
        fun j : Fin 7=>vec 8 (basisRows (contextId i ch false t) j) := by
      funext j
      rw [hMatch.2.2 t j]
    rw [he]
    exact (hm t).2

def baseLinearProfile : Fin 9 → Fin 14 := ![5,11,11,11,11,13,13,13,13]

def baseLinearOrientation : Fin 9 → ℕ := ![0,6,9,22,25,5,10,21,26]

def baseLinearChoice (n : Fin 9) : Fin (2^(nearPoints14 (baseLinearProfile n)).length) :=
  ⟨baseLinearOrientation n,by fin_cases n <;> decide⟩

def baseLinearTarget : Fin 9 → OriginalLinearTarget := ![FirstLinear.checkedTarget,LinearCase11_6_B.checkedTarget,LinearCase11_9_B.checkedTarget,LinearCase11_22_B.checkedTarget,LinearCase11_25_B.checkedTarget,LinearCase13_5_B.checkedTarget,LinearCase13_10_B.checkedTarget,LinearCase13_21_B.checkedTarget,LinearCase13_26_B.checkedTarget]

theorem all_nine_base_linear_good (n : Fin 9) : (baseLinearTarget n).good := by
  fin_cases n
  · exact FirstLinear.checkedTarget_good
  · exact LinearCase11_6_B.checkedTarget_good
  · exact LinearCase11_9_B.checkedTarget_good
  · exact LinearCase11_22_B.checkedTarget_good
  · exact LinearCase11_25_B.checkedTarget_good
  · exact LinearCase13_5_B.checkedTarget_good
  · exact LinearCase13_10_B.checkedTarget_good
  · exact LinearCase13_21_B.checkedTarget_good
  · exact LinearCase13_26_B.checkedTarget_good

theorem all_nine_base_linear_actual_targets (n : Fin 9) : ∀ h i k,
    literalTarget256 (baseLinearTarget n).target h i k=
      restrictionTarget FirstLinear.canonicalW h i k := by
  fin_cases n
  · exact FirstLinear.checkedTarget_matches_actual
  · exact LinearCase11_6_B.checkedTarget_matches_actual
  · exact LinearCase11_9_B.checkedTarget_matches_actual
  · exact LinearCase11_22_B.checkedTarget_matches_actual
  · exact LinearCase11_25_B.checkedTarget_matches_actual
  · exact LinearCase13_5_B.checkedTarget_matches_actual
  · exact LinearCase13_10_B.checkedTarget_matches_actual
  · exact LinearCase13_21_B.checkedTarget_matches_actual
  · exact LinearCase13_26_B.checkedTarget_matches_actual

theorem all_nine_base_linear_matches : ∀ n : Fin 9,
    BaseLinearMatches (baseLinearProfile n) (baseLinearChoice n) (baseLinearTarget n) := by
  decide +kernel

theorem all_nine_actual_base_linear_impossible (n : Fin 9)
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r)
    (hq : ∀ t h,D.b (e t) ⬝ᵥSem12SlotMinors.canonicalW h=
      bitF ((representativeProfiles14 (baseLinearProfile n) t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥSem12SlotMinors.canonicalW h=0)
    (hm : ∀ t,D.a (e t)∈fullBaseSpan (baseLinearProfile n) (baseLinearChoice n) true t ∧
      D.c (e t)∈fullBaseSpan (baseLinearProfile n) (baseLinearChoice n) false t) : False :=
  original_matching_base_linear_target_impossible (baseLinearTarget n)
    (all_nine_base_linear_good n) (all_nine_base_linear_actual_targets n)
    (baseLinearProfile n) (baseLinearChoice n) (all_nine_base_linear_matches n) D hD e hq hout hm

def baseLinearCode : Fin 276 → ℕ := ![9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,0,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,1,9,9,2,9,9,9,9,9,9,9,9,9,9,9,9,3,9,9,4,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,5,9,9,9,9,6,9,9,9,9,9,9,9,9,9,9,7,9,9,9,9,8,9,9,9,9,9]

theorem all_base_linear_codes_bounded : ∀ n,baseLinearCode n≤9 := by decide +kernel

theorem all_base_linear_code_matches : ∀ (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length)),
    baseLinearCode (baseLiveAddress i ch)<9 →
    ∃ n : Fin 9,baseLinearProfile n=i ∧ (baseLinearChoice n).val=ch.val := by
  decide +kernel

theorem actual_original_base_linear_choice_impossible
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length))
    (hq : ∀ t h,D.b (e t) ⬝ᵥSem12SlotMinors.canonicalW h=
      bitF ((representativeProfiles14 i t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥSem12SlotMinors.canonicalW h=0)
    (hm : ∀ t,D.a (e t)∈fullBaseSpan i ch true t ∧ D.c (e t)∈fullBaseSpan i ch false t)
    (hc : baseLinearCode (baseLiveAddress i ch)<9) : False := by
  obtain ⟨n,hi,hc⟩:=all_base_linear_code_matches i ch hc
  subst i
  have he : baseLinearChoice n=ch := Fin.ext hc
  subst ch
  exact all_nine_actual_base_linear_impossible n D hD e hq hout hm

theorem actual_original_profile14_only_FLAG_line_cases {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (i : Fin 14)
    (hq : ∀ t h,D.b (e t) ⬝ᵥSem12SlotMinors.canonicalW h=
      bitF ((representativeProfiles14 i t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥSem12SlotMinors.canonicalW h=0) :
    ∃ ch : Fin (2^(nearPoints14 i).length),
      (∀ t,D.a (e t)∈fullBaseSpan i ch true t ∧ D.c (e t)∈fullBaseSpan i ch false t) ∧
      baseChoiceZeroCode i ch=24 ∧ baseLiveCode (baseLiveAddress i ch)=11 ∧
      baseLinearCode (baseLiveAddress i ch)=9 := by
  obtain ⟨ch,hm,hz,hc⟩:=actual_original_profile14_base_capacity_survivor hr D hD e i hq hout
  have hb:=all_base_linear_codes_bounded (baseLiveAddress i ch)
  have he : baseLinearCode (baseLiveAddress i ch)=9 := by
    by_contra hn
    exact actual_original_base_linear_choice_impossible D hD e i ch hq hout hm (by omega)
  exact ⟨ch,hm,hz,hc,he⟩

end Sl3Rank.Sl3.Sem12SevenEightBaseDomains
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_linear_literal_radical_rows
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.original_matching_base_linear_target_impossible
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.all_nine_base_linear_good
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.all_nine_base_linear_actual_targets
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.all_nine_base_linear_matches
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.all_nine_actual_base_linear_impossible
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.all_base_linear_codes_bounded
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.all_base_linear_code_matches
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_original_base_linear_choice_impossible
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_original_profile14_only_FLAG_line_cases
